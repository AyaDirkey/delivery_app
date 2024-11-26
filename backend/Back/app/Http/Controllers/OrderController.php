<?php
namespace App\Http\Controllers;

use App\Models\Location;
use App\Permissions\Abilities;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Order;
use App\Models\Product;
use App\Models\BreakTable;
use App\Models\User;
use Illuminate\Support\Facades\Validator;

class OrderController extends Controller
{
    /////////////////////////// Aya's Code //////////////////////
    public function add_order(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'product_id' => 'required|exists:products,id', 
            'quantity' => 'required|integer|min:1', 
            'location_id' => 'nullable|exists:locations,id',
        ]);
        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }
        try {
            $user_id = Auth::id(); 
            if (!$user_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $product = Product::find($request->product_id);
            if (!$product) {
                return response()->json([
                    'success' => false,
                    'message' => 'Product not found',
                ], 404);
            }
            $quantityRequested = $request->quantity;
            if ($product->quantity < $quantityRequested) {
                return response()->json([
                    'success' => false,
                    'message' => 'Not enough stock available for the requested quantity',
                ], 400);
            }
            $product->quantity -= $quantityRequested;
            $product->save();
            $order = new Order;
            $order->user_id = $user_id;
            $order->product_id = $request->product_id;
            $order->quantity = $quantityRequested; 
            $order->save();
            return response()->json([
                'success' => true,
                'message' => 'Order created successfully',
                'data' => $order, 
            ], 201);
    
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while creating the order',
                'error' => $e->getMessage(),
            ], 500);
        }
    }
    
    
    public function myOrder(){
        try {
            $user_id = Auth::id();
            if (!$user_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $orders = Order::where('user_id', $user_id)->get();
                if ($orders->isEmpty()) {
                return response()->json([
                    'success' => true,
                    'message' => 'No orders found',
                    'data' => [],
                ], 200);
            }
            $totalPrice = $orders->sum(function ($order) {
                return $order->product->price; 
            });
            return response()->json([
                'success' => true,
                'message' => 'Orders retrieved successfully',
                'data' => $orders,
                'total_price' => $totalPrice,
            ], 200);
    
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while retrieving orders',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    
    public function confirmOrder(Request $request) {
        try {
            $userid = Auth::id();
            if (!$userid) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $orders = Order::where('user_id', $userid)->get();
            if ($orders->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'No orders in cart',
                ], 400);
            }
            $user = Auth::user();
            $name = $user->name;
            $phone = $user->phone;
                $location_id = $request->location_id ?? $user->location_id;
                if ($request->has('change_address') && $request->change_address == true) {
                $area = $request->area;
                $street = $request->street;
                if (!$area || !$street) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Area and street are required if changing the address.',
                    ], 400);
                }
            }
            $orderDetails = [];
            foreach ($orders as $item) {
                $newOrder = new Order;
                $newOrder->user_id = $userid;
                $newOrder->product_id = $item->product_id;
                $newOrder->location_id = $location_id;
                $newOrder->quantity = $item->quantity;
                $newOrder->status = 'Pending';
                $newOrder->save();
                $orderDetails[] = [
                    'product_name' => $item->product->name,
                    'quantity' => $item->quantity,
                    'price' => $item->product->price,
                ];
            }
                Order::where('user_id', $userid)->delete();
            $totalPrice = array_reduce($orderDetails, function ($total, $order) {
                return $total + ($order['price'] * $order['quantity']);
            }, 0);
                return response()->json([
                'success' => true,
                'message' => 'Order confirmed successfully. Your cart is now empty.',
                'data' => [
                    'name' => $name,
                    'phone' => $phone,
                    'location_id' => $location_id,
                    'orders' => $orderDetails,
                    'total_price' => $totalPrice,
                ],
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while confirming the order',
                'error' => $e->getMessage(),
            ], 500);
        }
    }
    
    
    public function Update_Order_Status(Request $request, $id) {
        $validated = $request->validate([
            'status' => 'required|in:canceled,delivering,delivered',
        ]);
        $order = Order::findOrFail($id);
        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found',
            ], 404);
        }
        $order->status = $request->status;
        $order->save();
        return response()->json([
            'success' => true,
            'message' => 'Order status updated successfully',
            'data' => $order,
        ], 200);
    }


    public function Get_All_User_Orders($id) {
            $orders = Order::where('user_id', $id)->get();
            if ($orders->isEmpty()) {
                return response()->json([
                    'success' => true,
                    'message' => 'No orders found for this user',
                    'data' => [],
                ], 200);
            }
            return response()->json([
                'success' => true,
                'message' => 'Orders retrieved successfully',
                'data' => $orders,
            ], 200);
    }
    ////////////////////////////// Salim's Code /////////////////////////
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'shop_id'=>null,
        'category_id'=>null,
        'order_id'=>null,
        'location_id'=>null,
        'quantity'=>null,
    ];
    public function store(Request $request)
    {
        /*
            [
                'location'=> 
                [
                    'longitude'=> ,
                    'langitude'=> ,
                    'city'=> ,
                    'street'=> ,
                ]
                'products'=>
                [
                    [
                        'product_id'=> ,
                        'quantity=>
                    ],
                    [
                        'product_id'=> ,
                        'quantity=>
                    ],
                    [
                        'product_id'=> ,
                        'quantity=>
                    ],
                ]
            ]


        */
        $totalPrice=0;
        foreach($request->data->products as $product_quantity){
            $product=Product::firstWhere('product_id',$product_quantity->product_id);
            if(is_null($product)){
                return response()->json([
                    'message' => 'some products not found'
                ]);
            }
            if($product->quantity < $product_quantity->quantity){
                return response()->json([
                    'message'=>"you're ordering more quantity than existed"
                ]);
            }
            $totalPrice=$totalPrice+$product_quantity->quantity * $product->price;
        }
        $locationAttributes=[
            $request->location->longitude,
            $request->location->langitude,
            $request->location->city,
            $request->location->street
        ];
        $id=Location::whereAll(['longitude','langitude','city','street'],$locationAttributes)->pluck('id');
        if(is_null($id)){
            $id=Location::create($locationAttributes)->pluck('id');
        }
        $attributes = [
            'user_id'=> $request->user()->user_id,
            'location_id'=>$id,
            'total_price'=>$totalPrice
        ];
        $order=Order::create($attributes);
        foreach($request->data->products as $product_quantity){
            $attributes=self::DEFAULTS;
            $attributes['product_id']=$product_quantity->product_id;
            $attributes['quantity']=$product_quantity->quantity;
            $product=Product::where('id',$attributes['product_id']);
            $product->quantity-=$attributes['quantity'];
            $product_quantity->save();
            $attributes['order_id']=$order->id;
            BreakTable::create($attributes);
        }
        return response()->json([
            'message' => 'order added',
            'data' => $order 
        ]);
    }
    
    public function index(Request $request){
        if($request->user()->tokenCan(Abilities::User)){
            $orders=Order::where('user_id',$request->user()->user_id);
            if(is_null($orders)){
                return response()->json([
                    'message' => "this user doesn't have orders yet"
                ]);
            }
            return response()->json([
                'message'=>" User order's send successfully",
                'data'=>$orders
            ]);
        }
        $orders=Order::paginate(10);
        return response()->json([
            'message'=> 'all order sent successfully',
            'data'=>$orders
        ]);
    }

    public function show(Request $request,$id){
        $order=Order::firstWhere('id',$id);
        if(is_null($order)){
            return response()->json([
                'message'=>'Order not found'
            ]);
        }
        if($request->user()->tokenCan(Abilities::User)){
            if($order->user_id != $request->user()->user_id){
                return response()->json([
                    'message'=>"you're not authorized"
                ]);
            }
        }
        return response()->json([
            'message' => 'order details sent successfully',
            'data' => $order
        ]);
    }

    public function destroy(Request $request){
        $order_id=Order::firstWhere('id',$request->data->order_id)->pluck('id');
        if(is_null($order_id)){
            return response()->json([
                'message' => 'Order not found'
            ]);
        }
        $order_user_id=Order::where('id',$order_id)->pluck('user_id');
        if($request->user()->tokenCan(Abilities::User)){
            if($request->user()->user_id!=$order_user_id){
                return response()->json([
                    'message' => "you're not authorized"
                ]);
            }
        }
        $relations=BreakTable::whereAll(
            ['user_id','shop_id','category_id','order_id'],
            [null,null,null,$order_id]
        );
        foreach ($relations as $product_quantity) {
            $product=Product::firstWhere('id',$product_quantity['product_id']);
            $product->quantity+=$product_quantity['quantity'];
            $product->save();
            $relation=BreakTable::where('id',$product_quantity['id']);
            $relations->delete();
        }
        $order=Order::where('id',$order_id);
        $order->delete();
        return response()->json([
            'message' => 'order deleted'
        ]);
    }
    public function update(Request $request){
        $order=Order::firstWhere('id',$request->data->order_id);
        if(is_null($order)){
            return response()->json([
                'message' => 'Order not found'
            ]);
        }
        if($request->user()->tokenCan(Abilities::User)){
            if($request->user()->user_id != $order->user_id)
            return response()->json([
                'message' => "you're not authorized"
            ]);
        }
        //// needs to be continued, depends on frontend
        ///// if data coming is the full order, has bug if the admin updated an order of another user
        self::destroy($request);
        self::store($request);
        /////// if only updates
    }
    public function updateStatus(Request $request)
    {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => "you're not authorized"
            ]);
        }
        $order=Order::firstWhere('id',$request->data->order_id);
        if(is_null($order)){
            return response()->json([
                'message' => 'Order not found'
            ]);
        }
        try{
            $order->status=$request->data->status;
            $order->save();
            return response()->json([
                'message' => "status updated successfully",
                'data' => $order
            ]);
        }catch(Exception $e){
            return response()->json([
                'message' => 'status value is not one of these values [Pending,Canceled,delivering,deliverd]'
            ]);
        }
    }
}
