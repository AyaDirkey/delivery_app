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


    public function add_order(Request $request){
    if (!$request->user()->tokenCan(Abilities::User)) {
        return response()->json([
            'message' => "you're not authorized"
        ], 403);
    }

    $totalPrice = 0;
    $totalDiscount = 0;
    $total_delivery_cost = 0;

    $userLocation = [
        'longitude' => $request->location['longitude'],
        'langitude' => $request->location['langitude']
    ];


    foreach ($request->data['products'] as $product_quantity){ 

        $product = Product::firstWhere('id', $product_quantity['product_id']);

         if ($product->quantity < $product_quantity['quantity']) {
             return response()->json([ 'message' => "you're ordering more quantity than existed" ], 400); 
            } 

          $discountedAmount = $product->price * ($product->discount / 100); 
          $discountedPrice = $product->price - $discountedAmount; 
          $totalProductPrice = $product_quantity['quantity'] * $discountedPrice; 
          $totalPrice += $totalProductPrice;
          $totalDiscount += $product_quantity['quantity'] * $discountedAmount;


          $shop = $product->shop;
          $shopLocation = [
              'longitude' => $shop->location->longitude,
              'langitude' => $shop->location->langitude
          ];


          $distance = $this->haversineGreatCircleDistance($userLocation['langitude'], $userLocation['longitude'], $shopLocation['langitude'], $shopLocation['longitude']);
          $deliveryCost =round( $distance * 10 ); 
          $total_delivery_cost += $deliveryCost;
          
          $productsDetails[] = [
            'product_name' => $product->name,
            'product_price' => $product->price,
            'discount' => $product->discount . '%' 
           ];
     }


    $locationAttributes = [
        'longitude' => $userLocation['longitude'],
        'langitude' => $userLocation['langitude'],
        'city' => $request->location['city'],
        'street' => $request->location['street']
    ];
    $location = Location::firstOrCreate($locationAttributes);

    $user = User::find($request->user()->id);

    $attributes = [ 
        'user_id' => $user->id,
        'total_price' => round($totalPrice),
        'total_delivery_cost' => round($total_delivery_cost, 2),
        'location_id' => $location->id,
    ];


    $order = Order::create($attributes);
    $order_data = $order->toArray(); 
    unset($order_data['user_id']);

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
        'order_data' => [
            'user_name' => $user->first_name,
            'product' => $productsDetails,
            'total_delivery_cost' => round($total_delivery_cost, 2),
            'total_discount' => round($totalDiscount, 2) . '%',
            'total_price' => round($totalPrice),
            'user_location' => $location
            ]
    ], 201);
}

    


    public function show_order(Request $request){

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

        $breakTable = BreakTable::where('order_id', $request->input('data.id'))->get();

        $products = []; 
        $totalPrice = 0; 
        foreach ($breakTable as $entry) { 
            $product = Product::firstWhere('id', $entry->product_id);
             if ($product) {
                 $discountedAmount = $product->price * ($product->discount / 100); 
                 $discountedPrice = $product->price - $discountedAmount; 
                 $totalProductPrice = $entry->quantity * $discountedPrice; 
                 $totalPrice += $totalProductPrice; 
                 $products[] = [
                 'name' => $product->name, 
                 'quantity' => $entry->quantity, 
                 'originalPrice' => $product->price, 
                 'discountPrice' => $product->discount . '%', 
                 'product_price_after_discount' => $discountedPrice ];
                 } 
                 else { 
                    return response()->json([ 
                        'message' => 'Product not found' 
                    ], 404);
                 }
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
    
    
    

        public function remove_order(Request $request) {
                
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


            $order_id = $order->id;
            $order_user_id = $order->user_id;

            $breakTable = BreakTable::where('order_id', $order_id)->get();

            foreach ($breakTable as $entry) {
                $product = Product::firstWhere('id', $entry->product_id);
                $product->quantity += $entry->quantity;
                $product->save();
                $entry->delete();
            }

            $order->delete();

            return response()->json([
                'message' => 'order deleted'
            ]);
        }



       public function update_order_status(Request $request){

        if (!$request->user()->tokenCan(Abilities::Admin)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }

        $order = Order::firstWhere('id',$request->input('data.order_id'));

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
    
    
    
    // public function index(Request $request){
    //     if (!$request->user()->tokenCan(Abilities::Admin)) {
    //         return response()->json([
    //             'message' => "you're not authorized"
    //         ], 403);
    //     }

    //     $orders=Order::Where('user_id',$request->user()->id)->get();
    //         if(is_null($orders)){
    //             return response()->json([
    //                 'message' => "this user doesn't have orders yet"
    //             ]);
    //         }
    //         return response()->json([
    //             'message'=>" User order's sent successfully",
    //             'data'=>$orders
    //         ]);
        
    //     return response()->json([
    //         'message'=> 'all orders sent successfully',
    //         'data'=>$orders
    //     ]);
    // }