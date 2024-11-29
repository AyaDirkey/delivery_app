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
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'order_id'=>null,
        'quantity'=>null,
    ];  

    public function store(Request $request){
    $totalPrice = 0;
    $totalDiscount = 0;
    $totalDeliveryCost = 0;
    $userLocation = [
        'longitude' => $request->location['longitude'],
        'langitude' => $request->location['langitude']
    ];
    foreach ($request->data['products'] as $product_quantity) {
        $product = Product::firstWhere('id', $product_quantity['product_id']);
        if (is_null($product)) {
            return response()->json([
                'message' => 'some products not found'
            ], 404);
        }
        if ($product->quantity < $product_quantity['quantity']) {
            return response()->json([
                'message' => "you're ordering more quantity than existed"
            ], 400);
        }
        $discountedPrice = $product->price;
        if (!is_null($product->discount)) {
            $discountedPrice = $product->price * ((100 - $product->discount) / 100);
            $totalDiscount += $product_quantity['quantity'] * ($product->price - $discountedPrice);
        }
        $totalPrice += $product_quantity['quantity'] * $discountedPrice;
        $shop = $product->shop;
        $shopLocation = [
            'longitude' => $shop->location->longitude,
            'langitude' => $shop->location->langitude
        ];
        $distance = $this->haversineGreatCircleDistance($userLocation['langitude'], $userLocation['longitude'], $shopLocation['langitude'], $shopLocation['longitude']);
        $deliveryCost =round( $distance * 10 ); 
        $totalDeliveryCost += $deliveryCost;
    }
    $locationAttributes = [
        'longitude' => $userLocation['longitude'],
        'langitude' => $userLocation['langitude'],
        'city' => $request->location['city'],
        'street' => $request->location['street']
    ];
    $location = Location::firstOrCreate($locationAttributes);
    $totalPrice = round($totalPrice);
    $attributes = [
        'total_price' => $totalPrice,
        'user_id' => $request->user()->id,
        'location_id' => $location->id,
        'delivery_cost' => $totalDeliveryCost 
    ];
    $order = Order::create($attributes);
    foreach ($request->data['products'] as $product_quantity) {
        $attributes = self::DEFAULTS;
        $attributes['product_id'] = $product_quantity['product_id'];
        $attributes['quantity'] = $product_quantity['quantity'];
        $product = Product::firstWhere('id', $attributes['product_id']);
        $product->quantity -= $attributes['quantity'];
        $product->save();
        $attributes['order_id'] = $order->id;
        BreakTable::create($attributes);
    }
    return response()->json([
        'message' => 'order added',
        'data' => [
            'order' => $order,
            'total_discount' => round($totalDiscount, 2) . '%',
            'total_delivery_cost' => round($totalDeliveryCost, 2)
        ]
    ], 201);
}
private function haversineGreatCircleDistance($langitudeFrom , $longitudeFrom, $langitudeTo, $longitudeTo, $earthRadius = 6371){
    $latFrom = deg2rad($langitudeFrom);
    $lonFrom = deg2rad($longitudeFrom);
    $latTo = deg2rad($langitudeTo);
    $lonTo = deg2rad($longitudeTo);

    $latDelta = $latTo - $latFrom;
    $lonDelta = $lonTo - $lonFrom;
    $angle = 2 * asin(sqrt(pow(sin($latDelta / 2), 2) + cos($latFrom) * cos($latTo) * pow(sin($lonDelta / 2), 2)));
    return $angle * $earthRadius;
}
    

    public function index(Request $request){
        if($request->user()->tokenCan(Abilities::User)){
            $orders=Order::Where('user_id',$request->user()->id)->get();
            if(is_null($orders)){
                return response()->json([
                    'message' => "this user doesn't have orders yet"
                ]);
            }
            return response()->json([
                'message'=>" User order's sent successfully",
                'data'=>$orders
            ]);
        }
        $orders=Order::paginate(10);
        return response()->json([
            'message'=> 'all orders sent successfully',
            'data'=>$orders
        ]);
    }

    public function show(Request $request){
        $order = Order::firstWhere('id', $request->input('data.id'));
        if (is_null($order)) {
            return response()->json([
                'message' => 'Order not found'
            ], 404);
        }
        if ($request->user()->tokenCan(Abilities::User)) {
            if ($order->user_id != $request->user()->id) {
                return response()->json([
                    'message' => "you're not authorized"
                ], 403);
            }
        }
        $relations = BreakTable::where('order_id', $request->input('data.id'))->get();
        $products = [];
        $totalPrice = 0;
        foreach($relations as $relation){
            $product = Product::firstWhere('id', $relation->product_id);
            $discountedPrice = $product->price;
            if (!is_null($product->discount)) {
                $discountedPrice = $product->price * ((100 - $product->discount) / 100);
            }
            $totalPrice += $relation->quantity * $discountedPrice;
            array_push($products, [
                'name' => $product->name,
                'quantity' => $relation->quantity,
                'originalPrice' => $product->price,
                'discountPrice' =>  $product->discount . '%',
            ]);
        }
        $totalPrice = round($totalPrice);
        $location = Location::firstWhere('id', $order->location_id);
        return response()->json([
            'message' => 'order details sent successfully',
            'data' => [
                'status' => $order->status,
                'totalPrice' => $totalPrice,
                'location' => $location,
                'products' => $products
            ]
        ], 200);
    }
    

        public function destroy(Request $request) {
            if (!isset($request->data['order_id'])) {
                return response()->json([
                    'message' => 'Order ID is missing'
                ]);
            }
            if($request->user()->tokenCan(Abilities::User)){
                if($request->user()->id != $request->data['order_id']){
                    return response()->json([
                        'message' => "you're not authorized"
                    ]);
                }
            }
            $order = Order::firstWhere('id', $request->data['order_id']);
            if (is_null($order)) {
                return response()->json([
                    'message' => 'Order not found'
                ]);
            }
            $order_id = $order->id;
            $order_user_id = $order->user_id;
            if ($request->user()->tokenCan(Abilities::User)) {
                if ($request->user()->id != $order_user_id) {
                    return response()->json([
                        'message' => "you're not authorized"
                    ]);
                }
            }
            $relations = BreakTable::where('order_id', $order_id)->get();
            foreach ($relations as $product_quantity) {
                $product = Product::firstWhere('id', $product_quantity->product_id);
                $product->quantity += $product_quantity->quantity;
                $product->save();
                $product_quantity->delete();
            }
            $order->delete();
            return response()->json([
                'message' => 'order deleted'
            ]);
        }

    public function updateStatus(Request $request)
    {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => "you're not authorized"
            ]);
        }
        $order=Order::firstWhere('id',$request->data['order_id']);
        if(is_null($order)){
            return response()->json([
                'message' => 'Order not found'
            ]);
        }
        try{
            $order->status=$request->data['status'];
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
   


    // public function update(Request $request){
    //     $order=Order::firstWhere('id',$request->data->order_id);
    //     if(is_null($order)){
    //         return response()->json([
    //             'message' => 'Order not found'
    //         ]);
    //     }
    //     if($request->user()->tokenCan(Abilities::User)){
    //         if($request->user()->user_id != $order->user_id)
    //         return response()->json([
    //             'message' => "you're not authorized"
    //         ]);
    //     }
    //     //// needs to be continued, depends on frontend
    //     ///// if data coming is the full order, has bug if the admin updated an order of another user
    //     self::destroy($request);
    //     self::store($request);
    //     /////// if only updates
    // }