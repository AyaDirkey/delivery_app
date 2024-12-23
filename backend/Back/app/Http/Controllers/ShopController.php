<?php

namespace App\Http\Controllers;
use App\Http\Requests\ShopStoreRequest;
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
                    ->paginate(10);
            return $this->ok(
                __('shop details sent'),
                [
                    'shop' => $shop,
                    'products' => $products,
                ]
            );
        }
        return $this->error(
            __('shop not found'),
            404
        );
    }


    public function store(ShopStoreRequest $request)
    {
        
        $attributes = $request->validate($request->rules());
        $shop = Shop::create($attributes);
        return $this->ok(
            __("category added"),
            $shop
        );
    }
    
}
