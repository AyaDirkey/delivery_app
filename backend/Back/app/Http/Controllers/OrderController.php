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
        'shop_id'=>null,
        'category_id'=>null,
        'order_id'=>null,
        'location_id'=>null,
        'quantity'=>null,
    ];   /*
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
    public function store(Request $request)
    {
        $totalPrice=0;
        foreach($request->data['products'] as $product_quantity){
            $product=Product::firstWhere('id',$product_quantity['product_id']);
            if(is_null($product)){
                return response()->json([
                    'message' => 'some products not found'
                ]);
            }
            if($product->quantity < $product_quantity['quantity']){
                return response()->json([
                    'message'=>"you're ordering more quantity than existed"
                ]);
            }
            $totalPrice=$totalPrice+$product_quantity['quantity'] * $product->price;
        }
        $locationAttributes=[
            'longitude' => $request->location['longitude'],
            'langitude' => $request->location['langitude'],
            'city' => $request->location['city'],
            'street' => $request->location['street']
        ];
        $locations=Location::all();
        $id=-1;
        foreach($locations as $location){
            if($location->longitude != $locationAttributes['longitude'])continue;
            if($location->langitude != $locationAttributes['langitude'])continue;
            if($location->city != $locationAttributes['city'])continue;
            if($location->street != $locationAttributes['street'])continue;
            $id=$location->id;
            break;


        $id=Location::whereAll(['longitude','langitude','city','street'],$locationAttributes)->pluck('id');
        if($id->isEmpty()){
            Location::create($locationAttributes);
            $id=Location::WhereAll(['longitude','langitude','city','street'],$locationAttributes)->pluck('id');

        }

        if($id==-1){
            $location=Location::create($locationAttributes);
            $id=$location->id;
        }

        $attributes = [
            'user_id'=> $request->user()->id,

            'total_price'=>$totalPrice,
            'user_id'=> $request->user()->id,
            'location_id'=>$id,
        ];
        /*return response()->json([
            'message' => 'check',
            'data' => $location
        ]);*/
                //     return response()->json([
        //     'message' => 'check',
        //     'data' => $id
        // ]);
        $order=Order::create($attributes);
        foreach($request->data['products'] as $product_quantity){
            $attributes=self::DEFAULTS;
            $attributes['product_id']=$product_quantity['product_id'];
            $attributes['quantity']=$product_quantity['quantity'];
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
    }}
    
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
