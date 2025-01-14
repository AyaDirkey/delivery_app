<?php

namespace App\Services;
use app\Models\Shop;
use app\Models\Product;
use app\Http\Requests\Shops\ShowShopRequest;
use Illuminate\Support\Facades\DB;
class ShopService
{
    public function index()
    {
        return Shop::with(['images','location'])->paginate(10);
    }
    
    public function show(ShowShopRequest $request, $user_id)
    {
        $shop = Shop::with(['images','location'])
            ->find($request->id);
        $products = Product::with(['images', 'category', 'shop'])
            ->where('shop_id', '=', $request->id)
            ->where('products.quantity', '>', 0)
            ->leftjoin('break_tables', function ($join) use ($user_id) {
                $join->on('products.id', '=', 'break_tables.product_id')
                    ->where('break_tables.user_id', '=', $user_id);
            })
            ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as is_favourite'))
            ->paginate(10);
        return [
            'shop' => $shop,
            'products' => $products
        ];
    }
}