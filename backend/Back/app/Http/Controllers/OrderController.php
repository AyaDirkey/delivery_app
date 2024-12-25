<?php
namespace App\Http\Controllers;

use App\Http\Requests\Orders\CancelOrderRequest;
use App\Http\Requests\Orders\ShowOrderRequest;
use App\Http\Requests\Orders\StoreOrderRequest;
use App\Http\Requests\Orders\UpdateOrderStatusRequest;
use App\Models\Location;
use App\Permissions\Abilities;
use App\Services\FirebaseService;
use Illuminate\Http\Request;
use App\Models\Order;
use App\Models\User;
use App\Models\BreakTable;

class OrderController extends APIController
{

    protected $firebase;

    public function __construct(FirebaseService $firebase){
        $this->firebase =$firebase;
    }
    public function index(Request $request){
        if ($request->user()->tokenCan(Abilities::ADMIN)) {
            $orders=Order::paginate(10);
            return $this->ok(
                __('orders sent successfully'),
                $orders
            );
        }
        $orders=Order::Where('user_id',$request->user()->id)->paginate(10);

        return $this->ok(
            __("User's orders sent successfully"),
            $orders
        );
    }

    public function show(ShowOrderRequest $request)
    {

        $order = Order::firstWhere('id', $request->id);

        $relations = BreakTable::where('order_id', $request->id)->get();

        $products = $this->orderProducts($relations);

        $location = Location::firstWhere('id', $order->location_id);

        return $this->ok(
            __('order details sent'),
            [
                'order' => $order,
                'location' => $location,
                'products' => $products
            ]
        );
    }

    public function store(StoreOrderRequest $request)
    {
        $check=$this->checkQuantity($request->products);
        if(!$check['available']){
            return $this->message(
                __("you're ordering more quantity than available"),
                0,
            );
        }
        $attributes['pay_method']=$request->pay_method;
        $attributes['status']='pending';
        $attributes['location_id']=$this->location($request->location);
        $attributes['user_id']=$request->user()->id;
        $attributes['total_price']=$check['total_price'];

        $order = Order::create($attributes);
        
        $this->bookProducts($request->products,$order->id);

        return $this->ok(
            __('order added'),
            $order
        );
    }


    public function cancel(CancelOrderRequest $request)
    {

        $order = Order::with('relations')->firstWhere('id', $request->id);

        $this->cancelBookedProducts($order->relations);

        $message=$order->pay_method=='cash'? "order canceled" : "order canceled, and money returned back";
        $order->delete();

        return $this->message(
            $message
        );
    }



    public function updateOrderStatus(UpdateOrderStatusRequest $request)
    {
        $order = Order::firstWhere('id', $request->id);
        $user = User::firstWhere('id',$order->user_id);
        $order->status = $request->status;
        /// send notification
        $this->firebase->sendNotification($user->fcm_token, 'Order status updated', "your order status is now" . $request->status);
        $order->save();

        return $this->ok(
            __("order status updated successfully"),
            $order
        );
    }
    
}


