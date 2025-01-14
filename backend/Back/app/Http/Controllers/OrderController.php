<?php
namespace App\Http\Controllers;

use App\Http\Requests\Driver\DriverIndexOrderRequest;
use App\Http\Requests\Driver\PickOrderRequest;
use App\Http\Requests\Orders\CancelOrderRequest;
use App\Http\Requests\Orders\ShowOrderRequest;
use App\Http\Requests\Orders\StoreOrderRequest;
use App\Http\Requests\Orders\UpdateOrderStatusRequest;
use App\Http\Requests\Driver\ShowAcceptedOrdersRequest;
use App\Models\Location;
use App\Notifications\EmailVerificationNotification;
use App\Permissions\Abilities;
use App\Services\FirebaseService;
use Illuminate\Http\Request;
use App\Models\Order;
use App\Models\User;
use App\Models\BreakTable;
use kreait\Firebase\Factory;
use Kreait\Firebase\Messaging\CloudMessage;
use Notification;
class OrderController extends APIController
{
    protected $firebase;
    protected const STATUSTONAME = [
        '0' => 'peding',
        '1' => 'delivering',
        '2' => 'delivered',
        '3' => 'received'
    ];

    public function __construct(FirebaseService $firebase)
    {
        $this->firebase = $firebase;
    }
    public function index(Request $request)
    {
        if ($request->user()->tokenCan(Abilities::ADMIN)) {
            $orders = Order::with(['user', 'location'])
                ->paginate(10);
            return $this->ok(
                __('orders sent successfully'),
                $orders
            );
        }
        $orders = Order::with(['user', 'location', 'driver'])
            ->where('user_id', $request->user()->id)
            ->where('status', '!=', '3')
            ->orderBy('created_at', 'desc')
            ->paginate(10);

        return $this->ok(
            __("User's orders sent successfully"),
            $orders
        );
    }
    public function driverIndex(DriverIndexOrderRequest $request)
    {
        $orders = Order::with([
            'user',
            'driver',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->where('status', '=', '0')
            ->get();
        return $this->ok(
            'pending orders sent',
            $orders
        );
    }
    public function show(ShowOrderRequest $request)
    {
        $order = Order::with([
            'user',
            'driver.images',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->find($request->id);
        return $this->ok(
            __('order details sent'),
            [
                'order' => $order,
            ]
        );
    }
    public function showAcceptedOrders(ShowAcceptedOrdersRequest $request)
    {
        $orders = Order::with([
            'user.images',
            'driver.images',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->where('driver_id', '=', $request->user()->id)
            ->where('status', '!=', '3')
            ->get();
        return $this->ok(
            'driver orders sent',
            $orders
        );
    }
    public function store(StoreOrderRequest $request)
    {
        if (!is_null($request->id)) {
            $order = Order::find($request->id);
            if ($order->status != '0') {
                return $this->error(
                    'order is already on the way',
                    1
                );
            }
            self::updateCancel($request->id);
        }
        $check = $this->checkQuantity($request->products);
        if (!$check['available']) {
            return $this->error(
                __("you're ordering more quantity than available"),
                0,
            );
        }
        $attributes['pay_method'] = $request['pay_method'];
        $attributes['status'] = '0';
        $attributes['location_id'] = $this->location($request['location']);
        $attributes['user_id'] = $request->user()->id;
        $attributes['total_price'] = $check['total_price'];

        $order = Order::create($attributes);

        $this->bookProducts($request->products, $order->id);

        return $this->ok(
            __('order added'),
            $order
        );
    }
    public function cancel(CancelOrderRequest $request)
    {
        $order = Order::with('relations')->find('id', $request->id);

        $this->cancelBookedProducts($order->relations);

        $message = $order->pay_method == 'cash' ? "order canceled" : "order canceled, and money returned back";
        $order->delete();

        return $this->message(
            $message
        );
    }
    public function updateOrderStatus(UpdateOrderStatusRequest $request)
    {
        $order = Order::find($request->id);
        $user = User::find($order->user_id);
        $order->status = $request->status;
        $order->save();
        /// send notification or email
        $title = 'Order status updated';
        $body = "your order status is now ";

        if ($user->fcm_token != null)
            $this->firebase->sendNotification(
                $user->fcm_token,
                $title,
                $body . self::STATUSTONAME[$request->status],
                ['order_id' => $order->id]
            );
        else
            $user->notify(new EmailVerificationNotification(self::STATUSTONAME[$request->status], $body, $title));
        return $this->ok(
            __("order status updated successfully"),
            $order
        );
    }
    protected function updateCancel($id)
    {
        $order = Order::with('relations')->find($id);

        $this->cancelBookedProducts($order->relations);

        $message = $order->pay_method == 'cash' ? "order canceled" : "order canceled, and money returned back";
        $order->delete();

        return $this->message(
            $message
        );
    }
    public function pick(PickOrderRequest $request)
    {
        $order = Order::with([
            'user',
            'driver',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->find($request->id);
        if ($order['status'] != '0') {
            return $this->error(
                'someone picked this order',
                0
            );
        }
        $user = User::find($order->user_id);
        $token = $user->fcm_token;
        $order->status = '1';
        $order->driver_id = $request->user()->id;
        $order->save();
        $title = 'Order status updated';
        $body = "your order status is now ";
        if (is_null($token)) {
            $user->notify(new EmailVerificationNotification(self::STATUSTONAME['1'], $body, $title));
        } else {
            $this->firebase->sendNotification(
                $token,
                $title,
                $body . self::STATUSTONAME['1'],
                ['order_id' => $order->id]
            );
        }
        return $this->ok(
            'order picked',
            $order
        );
    }

    public function history(Request $request)
    {
        if ($request->user()->type == 'A') {
            return $this->error('unauthorized', 0);
        }
        if ($request->user()->type == 'D') {
            $orders = Order::where('driver_id', '=', $request->user()->id)
                ->orderBy('created_at', 'desc')
                ->paginate(10);
        } else {
            $orders = Order::where('user_id', '=', $request->user()->id)
                ->orderBy('created_at', 'desc')
                ->paginate(10);
        }

        return $this->ok(
            __("User's orders sent successfully"),
            $orders
        );
    }
}


