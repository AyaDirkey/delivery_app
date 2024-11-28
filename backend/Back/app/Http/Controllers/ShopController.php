<?php

namespace App\Http\Controllers;

use App\Permissions\Abilities;
use Illuminate\Http\Request;
use App\Models\Shop;
use App\Models\Product;
use Exception;
class ShopController extends Controller
{
    
    public function index(){
        $shops = Shop::paginate(10);
        return response()->json([
            'message' => 'shops sent',
            'data' => $shops
            ] , 200);
    }

    public function show(Request $request){
        $shop = Shop::find($request->data['id']);
        if($shop){
            /*$data=Product::all();
            $products=[];
            foreach($data as $product){
                if($product->shop_id != $request->data['id'])continue;
                array_push($products,$product);
            } */
           $products = Product::where('shop_id',$request->data['id'])->get();           
            return response()->json([
                'message' => 'shop details sent ',
                'data' => [
                    'shopName'=> $shop->name,
                    'products' => $products
                ]
            ] , 200);
        }else{
            return response()->json([
                'message' => 'Shop not found'
            ]);
        }
    }

    public function store(Request $request){
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        try{
            $validated = $request->validate([
                'name' => 'required|unique:shops,name'
            ]);
            $shop = new Shop();
            $shop->name = $request->name;
            $shop->save();
            return response()->json('Shop Added' , 201);
        }catch(Exception $e){
            return response()->json([
                'message' => 'there is already a shop with this name'
            ] , 500);
        }
    }

    public function search(Request $request){
        $name='%' . $request->input('data.name') . '%';
        $shops = Shop::where('name','like',$name)->get();
        if(! $shops->isEmpty()){
            return response()->json([
            'message' => 'shops sent',
            'data' => $shops
            ]);
        }
        
        return response()->json([
            'message' => 'No shops found'
        ]);
        
    }
}
