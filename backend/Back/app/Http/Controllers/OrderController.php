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
    protected $messaging;

    public function __construct(){
        $this->messaging = (new Factory())
            ->withServiceAccount('/storage/app/firebase/firebase_credentials.json')
            ->createMessaging();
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
        $orders = Order::with(['user', 'location'])
            ->Where('user_id', $request->user()->id)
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
            ->where('status', '=', 'Pending')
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
            'driver',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->firstWhere('id', $request->id);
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
            'driver',
            'location',
            'breakTable.product.images',
            'breakTable.product.shop'
        ])
            ->where('driver_id', '=', $request->user()->id)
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
            if ($order->status != 'pending') {
                return $this->error(
                    'order is already on the way',
                    1
                );
            }
            self::updateCancel($request->id);
        }
        $check = $this->checkQuantity($request->products);
        if (!$check['available']) {
            return $this->message(
                __("you're ordering more quantity than available"),
                0,
            );
        }
        $attributes['pay_method'] = $request['pay_method'];
        $attributes['status'] = 'pending';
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
        $order = Order::firstWhere('id', $request->id);
        $user = User::firstWhere('id', $order->user_id);
        $order->status = $request->status;
        /// send notification
        //$firebase = new FirebaseService();
        $title = 'Order status updated';
        $body = "your order status is now" . $request->status;

        $notification = Notification::create($title, $body);
        $message = CloudMessage::withTarget('token', $user->fcm_token)
            ->withNotification($notification);
        $this->messaging->send($message);
        $order->save();

        return $this->ok(
            __("order status updated successfully"),
            $order
        );
    }
    protected function updateCancel($id)
    {
        $order = Order::with('relations')->firstWhere('id', $id);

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
        if ($order['status'] != 'pending') {
            return $this->error(
                'someone picked this order',
                0
            );
        }
        $order->status = 'delivering';
        $order->driver_id = $request->user()->id;
        $order->save();
        return $this->ok(
            'order picked',
            $order
        );
    }
}


