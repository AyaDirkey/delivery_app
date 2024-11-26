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

    public function show($id){
        $shop = Shop::find($id);
        if($shop){
            $products=Product::where('shop_id',$id);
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

    public function update($id , Request $request){
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        try{
            $validated = $request->validate([
                'name' => 'required|unique:shops,name'
            ]);
            Shop::where('id' , $id)->update(['name' => $request->name]);
            return response()->json([
                'message' => 'Shop Updated'
                ] , 200 );
        }catch(Exception $e){
            return response()->json([
                'message' => "can't update shop name to another existing shop name"
            ] , 500);
        }
    }

    public function delete(Request $request,$id){
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        $shop = Shop::find($id);
        if($shop){
            $shop->delete();
            return response()->json([
                'message' => 'Shop Deleted'
            ]);
        }else{
            return response()->json([
                'message' => 'shop not found'
            ]);
        }
    }

    public function search($name){
        /// must change
        if($name){
        return Shop::where("name",$name)->get();
        }else{
            return response()->json(['message' => 'No Shops found'], 404);
        }
    }
}
