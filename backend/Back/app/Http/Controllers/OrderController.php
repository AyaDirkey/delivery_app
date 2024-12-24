<?php
namespace App\Http\Controllers;

use App\Http\Requests\Orders\CancelOrderRequest;
use App\Http\Requests\Orders\ShowOrderRequest;
use App\Http\Requests\Orders\StoreOrderRequest;
use App\Http\Requests\Orders\UpdateOrderStatusRequest;
use App\Models\Location;
use App\Permissions\Abilities;
use Exception;
use Illuminate\Http\Request;
use App\Models\Order;
use App\Models\Product;
use App\Models\BreakTable;
use App\Models\User;

class OrderController extends APIController
{
    public const DEFAULTS = [
        'user_id' => null,
        'product_id' => null,
        'order_id' => null,
        'quantity' => null,
        'product_price'=> null
    ];

    public function index(Request $request){
        if ($request->user()->tokenCan(Abilities::ADMIN)) {
            $orders=Order::paginate(10);
            return $this->ok(
                __('orders sent successfully'),
                $orders
            );
        }
        $orders=Order::Where('user_id',$request->user()->id)->get();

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
        $attributes['status']='Pending';
        $attributes['location_id']=$this->location($request->location);
        $attributes['user_id']=$request->user()->id;
        $attributes['total_price']=$check['total_price'];

        $order = Order::create($attributes);
        
        $this->bookProducts($request->products,$order->id);

        return $this->ok(
            __('order added'),
            $order,
            1
        );
    }


    public function cancel(CancelOrderRequest $request)
    {

        $order = Order::with('relations')->firstWhere('id', $request->id);

        $this->cancelBookedProducts($order->relations);

        $message=$order->pay_method=='Cash'? "order canceled" : "order canceled, and money returned back";
        $order->delete();

        return $this->message(
            $message,
            1
        );
    }



    public function updateOrderStatus(UpdateOrderStatusRequest $request)
    {
        $order = Order::firstWhere('id', $request->input('data.order_id'));

        $order->status = $request->status;
        /// send notification
        $order->save();

        return $this->ok(
            __("order status updated successfully"),
            $order,
            1
        );
    }
    

// need to check price
//     public function update(Request $request) {

//         $totalPrice = 0; 
//         $totalDiscount = 0;
    
//         if (!$request->user()->tokenCan(Abilities::USER)) {
//             return response()->json([
//                 'message' => "You're not authorized"
//             ], 403);
//         }
    
//         $order = Order::firstWhere('id', $request->input('data.id'));
    
//         // Update location
//         $location = Location::find($order->location_id);
//         if ($location) {
//             if ($request->has('data.location.longitude')) {
//                 $location->longitude = $request->input('data.location.longitude');
//             }
//             if ($request->has('data.location.langitude')) {
//                 $location->langitude = $request->input('data.location.langitude');
//             }
//             if ($request->has('data.location.city')) {
//                 $location->city = $request->input('data.location.city');
//             }
//             if ($request->has('data.location.street')) {
//                 $location->street = $request->input('data.location.street');
//             }
            
//             $location->save();
//         }
    
//         // Update product quantity
//         if ($request->has('data.products')) {
//             foreach ($request->input('data.products') as $product_quantity) {
//                 $product = Product::firstWhere('id', $product_quantity['product_id']);
//                 if ($product === null) {
//                     return response()->json(['message' => "Product not found"], 404);
//                 }
    
//                 $breakEntry = BreakTable::where('order_id', $request->input('data.id'))
//                                         ->where('product_id', $product_quantity['product_id'])
//                                         ->first();
    
//                 if ($breakEntry) {
//                     // Update existing product quantity
//                     $originalQuantity = $breakEntry->quantity;
//                     $quantityChange = $product_quantity['quantity'] - $originalQuantity;
    
//                     if ($quantityChange > 0 && $quantityChange > $product->quantity) {
//                         return response()->json(['message' => "You're ordering more quantity than exists"], 400);
//                     }
    
//                     if ($quantityChange > 0) {
//                         $product->quantity -= $quantityChange;
//                     } else {
//                         $product->quantity += abs($quantityChange);
//                     }
//                     $product->save();
    
//                     $discountedAmount = $product->price * ($product->discount / 100);
//                     $discountedPrice = $product->price - $discountedAmount;
//                     $totalProductPrice = $product_quantity['quantity'] * $discountedPrice;
//                     $totalPrice += $totalProductPrice;
//                     $totalDiscount += $product_quantity['quantity'] * $discountedAmount;
    
//                     $breakEntry->quantity = $product_quantity['quantity'];
//                     $breakEntry->save();
//                 } else {
//                     // Add new product to order
//                     if ($product_quantity['quantity'] > $product->quantity) {
//                         return response()->json(['message' => "You're ordering more quantity than exists"], 400);
//                     }
//                     $product->quantity -= $product_quantity['quantity'];
//                     $product->save();
    
//                     $discountedAmount = $product->price * ($product->discount / 100);
//                     $discountedPrice = $product->price - $discountedAmount;
//                     $totalProductPrice = $product_quantity['quantity'] * $discountedPrice;
//                     $totalPrice += $totalProductPrice;
//                     $totalDiscount += $product_quantity['quantity'] * $discountedAmount;
    
//                     BreakTable::create([
//                         'order_id' => $request->input('data.id'),
//                         'product_id' => $product_quantity['product_id'],
//                         'quantity' => $product_quantity['quantity']
//                     ]);
//                 }
//             }
//         }
    
//         // Remove product from order
//         if ($request->has('data.remove_products')) {
//             foreach ($request->input('data.remove_products') as $remove_product) {
//                 $product = Product::firstWhere('id', $remove_product['product_id']);
//                 if ($product === null) {
//                     return response()->json(['message' => "Product not found"], 404);
//                 }
    
//                 $breakEntry = BreakTable::where('order_id', $request->input('data.id'))
//                                         ->where('product_id', $remove_product['product_id'])
//                                         ->first();
//                 if ($breakEntry) {
//                     // Adjust product quantity back to stock
//                     $product->quantity += $breakEntry->quantity;
//                     $product->save();
    
//                     $discountedAmount = $product->price * ($product->discount / 100);
//                     $discountedPrice = $product->price - $discountedAmount;
//                     $totalProductPrice = $breakEntry->quantity * $discountedPrice;
//                     $totalPrice -= $totalProductPrice;
//                     $totalDiscount -= $breakEntry->quantity * $discountedAmount;
    
//                     // Delete entry from BreakTable
//                     $breakEntry->delete();
//                 }
//             }
//         }
    
//         // Delete entire order
//         if ($request->has('data.delete_order') && $request->input('data.delete_order')) {
//             foreach (BreakTable::where('order_id', $request->input('data.id'))->get() as $breakEntry) {
//                 $product = Product::firstWhere('id', $breakEntry->product_id);
//                 if ($product) {
//                     $product->quantity += $breakEntry->quantity;
//                     $product->save();
//                 }
//                 $breakEntry->delete();
//             }
//             $order->delete();
//             return response()->json([
//                 'message' => 'Order deleted successfully'
//             ], 200);
//         }
    
//         $order->total_price = $totalPrice;
//         $order->save();
    
//         return response()->json([
//             'message' => 'Order updated successfully',
//             'data' => $order,
//             'totalPrice' => $totalPrice,
//             'totalDiscount' => $totalDiscount,
//         ], 200);
//     }

 
    
    
}


