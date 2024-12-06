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
    public const DEFAULTS = [
        'user_id' => null,
        'product_id' => null,
        'order_id' => null,
        'quantity' => null,
    ];

    public function index(Request $request){
        if (!$request->user()->tokenCan(Abilities::USER)) {
            $orders=Order::paginate(10);
            return response()->json([
                'message'=> 'orders sent successfully',
                'data'=>$orders
            ]);
        }
        $orders=Order::Where('user_id',$request->user()->id)->get();

        return response()->json([
            'message'=>" User's orders sent successfully",
            'data'=>$orders
        ]);
    }

     
    public function store(Request $request)
    {
        if ($request->user()->tokenCan(Abilities::ADMIN)) {
            return response()->json([
                'message' => __("you're not authorized"),
            ], 403);
        }

        $totalPrice = 0;
        $totalDiscount = 0;
        $total_delivery_cost = 0;


        foreach ($request->data['products'] as $product_quantity) {

            $product = Product::firstWhere('id', $product_quantity['product_id']);

            if ($product->quantity < $product_quantity['quantity']) {
                return response()->json([ 'message' => __("you're ordering more quantity than exists"),], 400);
            }

            $discountedAmount = $product->price * ($product->discount / 100);
            $discountedPrice = $product->price - $discountedAmount;
            $totalProductPrice = $product_quantity['quantity'] * $discountedPrice;
            $totalPrice += $totalProductPrice;
            $totalDiscount += $product_quantity['quantity'] * $discountedAmount;


            $productsDetails[] = [
                'product_name' => $product->name,
                'product_price' => $product->price,
                'discount' => $product->discount . '%'
            ];
        }
        $total_delivery_cost=20;

        $locationAttributes = [
            'longitude' => $request->data['longitude'],
            'langitude' => $request->data['langitude'],
            'city' => $request->data['location']['city'],
            'street' => $request->data['location']['street']
        ];
        $location = Location::firstOrCreate($locationAttributes);

        $user = User::find($request->user()->id);

        $attributes = [
            'user_id' => $user->id,
            'total_price' => $totalPrice,
            'total_delivery_cost' => $total_delivery_cost, 
            'location_id' => $location->id,
        ];


        $order = Order::create($attributes);

        foreach ($request->data['products'] as $product_quantity) {
            $attributes = self::DEFAULTS;
            $attributes['product_id'] = $product_quantity['product_id'];
            $attributes['quantity'] = $product_quantity['quantity'];
            $attributes['order_id'] = $order->id;
            $product = Product::firstWhere('id', $attributes['product_id']);
            $product->quantity -= $attributes['quantity'];
            $product->save();
            BreakTable::create($attributes);
        }

        return response()->json([
            'message' => __('order added'),
            'data' => [
                'user_name' => $user->first_name,
                'product' => $productsDetails,
                'total_delivery_cost' => $total_delivery_cost ,
                'total_discount' => $totalDiscount,
                'total_price' => $totalPrice,
                'delivery_location' => $location
            ]
        ], 201);
    }




    public function show(Request $request)
    {

        $order = Order::firstWhere('id', $request->input('data.id'));

        if ($request->user()->tokenCan(Abilities::USER)) {
            if ($order->user_id != $request->user()->id) {
                return response()->json([
                   'message' => __("you're not authorized"),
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
                    'product_price_after_discount' => $discountedPrice
                ];
            } else {
                return response()->json([
                    'message' => __("product not found"),
                ], 404);
            }
        }

        $totalPrice = round($totalPrice);
        $location = Location::firstWhere('id', $order->location_id);

        return response()->json([
            'message' => __('order details sent'),
            'data' => [
                'status' => $order->status,
                'totalPrice' => $totalPrice,
                'location' => $location,
                'products' => $products
            ]
        ], 200);
    }




    public function destory(Request $request)
    {

        $order = Order::firstWhere('id', $request->input('data.id'));

        if ($request->user()->tokenCan(Abilities::USER)) {
            if ($order->user_id != $request->user()->id) {
                return response()->json([
                    'message' => __("you're not authorized"),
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
            'message' => __("order canceled"),
        ]);
    }



    public function updateOrderStatus(Request $request)
    {

        if ($request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => __("you're not authorized"),
            ], 403);
        }

        $order = Order::firstWhere('id', $request->input('data.order_id'));

        try {
            $order->status = $request->data['status'];
            $order->save();

            return response()->json([
                'message' => __("order status updated successfully"),
                'data' => $order
            ]);

        } catch (Exception $e) {
            return response()->json([
                'message' => __("status value is not one of these values [Pending,Canceled,delivering,deliverd]"),

            ]);
        }
    }

    
    public function update(Request $request) {

        $totalPrice = 0; 
        $totalDiscount = 0;
    
        if (!$request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => "You're not authorized"
            ], 403);
        }
    
        $order = Order::firstWhere('id', $request->input('data.id'));
    
        // Update location
        if ($request->has('data.location_id')) {
            $order->location_id = $request->input('data.location_id');
        } else {
            $location = Location::find($order->location_id);
    
            if ($location) {
                if ($request->has('data.location.longitude')) {
                    $location->longitude = $request->input('data.location.longitude');
                }
                if ($request->has('data.location.langitude')) {
                    $location->langitude = $request->input('data.location.langitude');
                }
                if ($request->has('data.location.city')) {
                    $location->city = $request->input('data.location.city');
                }
                if ($request->has('data.location.street')) {
                    $location->street = $request->input('data.location.street');
                }
                
                $location->save();
            } else {
                return response()->json([
                    'message' => "Location not found"
                ], 404);
            }
        }
    
        // Update product quantities
        if ($request->has('data.products')) {
            foreach ($request->input('data.products') as $product_quantity) {
                $product = Product::firstWhere('id', $product_quantity['product_id']);
                if ($product === null) {
                    return response()->json(['message' => "Product not found"], 404);
                }
    
                $breakEntry = BreakTable::where('order_id', $request->input('data.id'))
                                        ->where('product_id', $product_quantity['product_id'])
                                        ->first();
    
                if ($breakEntry) {
                    $originalQuantity = $breakEntry->quantity;
                    $quantityChange = $product_quantity['quantity'] - $originalQuantity;
    
                    if ($quantityChange > 0 && $quantityChange > $product->quantity) {
                        return response()->json(['message' => "You're ordering more quantity than exists"], 400);
                    }
                    if ($quantityChange > 0) {
                        $product->quantity -= $quantityChange;
                    } else {
                        $product->quantity += abs($quantityChange);
                    }
                    $product->save();
    
                    $discountedAmount = $product->price * ($product->discount / 100);
                    $discountedPrice = $product->price - $discountedAmount;
                    $totalProductPrice = $product_quantity['quantity'] * $discountedPrice;
                    $totalPrice += $totalProductPrice;
                    $totalDiscount += $product_quantity['quantity'] * $discountedAmount;
    
                    $breakEntry->quantity = $product_quantity['quantity'];
                    $breakEntry->save();
                }
            }
        }
    
        $order->total_price = $totalPrice;


        $order->save();
        return response()->json([
            'message' => 'Order updated successfully',
            'data' => $order,
            'totalPrice' => $totalPrice,
            'totalDiscount' => $totalDiscount,
        ], 200);
    }
    
    
    


}


