<?php

namespace App\Http\Controllers;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Laravel\Sanctum\PersonalAccessToken;
use App\Permissions\Abilities;
use Illuminate\Http\Request;
use App\Models\Shop;
use App\Models\Product;
use Exception;
class ShopController extends APIController
{
    public function index()
    {
        $shops = Shop::paginate(10);
        
        return $this->ok(
            __('shops sent'),
            $shops
        );
    }


    public function show(Request $request)
    {
        $shop = Shop::find($request->data['id']);
        if ($shop) {
            if ($request->hasHeader('Authorization')) { 
                $token = str_replace('Bearer ', '', $request->header('Authorization')); 
                $accessToken = PersonalAccessToken::findToken($token); 
                if ($accessToken) { 
                    Auth::setUser($accessToken->tokenable); 
                }
            }
            if(!Auth::user())$user_id=0;
            else $user_id=Auth::user()->id;
            $products = DB::table('products')
                    ->where('shop_id','=',$request->data['id'])
                    ->leftjoin('break_tables', function($join) use ($user_id){
                        $join->on('products.id','=','break_tables.product_id')
                            ->where('break_tables.user_id', '=', $user_id);
                    })
                    ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as isFavourite'))
                    ->get();
            return $this->ok(
                __('shop details sent'),
                [
                    'shop_name' => $shop->name,
                    'products' => $products,
                    'image_url' => $shop->image
                ]
            );
        }
        return $this->error(
            __('shop not found'),
            404
        );
    }


    public function store(Request $request)
    {
    
        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|unique:shops,name',
                'image' => 'required|image|mimes:jpg,png,jpeg,gif,svg|max:2048',
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => __("Validation failed"),
                    'errors' => $validator->errors()
                ], 400);
            }
    
            $shop = new Shop();
            $shop->name = $request->input('name');
    
            $file = $request->file('image');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;
            $file->storeAs('public/shops', $filename);
            $shop->image = $filename;
    
            $shop->save();
    
            return $this->ok(
                __('shop added'),
                [
                    'name' => $shop->name,
                    'image' => $shop->image, 
                ]
            );
    
        } catch (Exception $e) {
            return response()->json([
                'message' => __('an error occurred while creating shop'),
                'data' => $e->getMessage()
            ], 500);
        }
    }
    


}
