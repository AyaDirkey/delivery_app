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
        $shops = Shop::with('images')->paginate(10);
        
        return $this->ok(
            __('shops sent'),
            $shops
        );
    }


    public function show(Request $request)
    {
        $shop = Shop::find($request->data['id']);
        if ($shop) {
            $user_id = $this->checkUserID($request);
            $products = Product::where('shop_id', '=', $request->id)
            ->with(['images','category'])
            ->leftjoin('break_tables', function ($join) use ($user_id) {
                $join->on('products.id', '=', 'break_tables.product_id')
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
        if ($request->user()->tokenCan(Abilities::USER)) {
            return $this->error('unauthorized', 304);
        }
        $attributes = $request->validate($request->rules());
        $shop = Shop::create($attributes);
        $this->addImages($request->images, 'shop_id', $shop->id,'shops');

        return $this->ok(
            __("category added"),
            $shop
        );
    }
    
}
