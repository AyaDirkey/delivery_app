<?php

namespace App\Http\Controllers;
use App\Http\Requests\Shops\StoreShopRequest;
use App\Http\Requests\Shops\ShowShopRequest;
use App\Services\ShopService;
use Illuminate\Support\Facades\DB;
use App\Permissions\Abilities;
use App\Models\Shop;
use App\Models\Product;
class ShopController extends APIController
{

    protected $service;
    public function __construct(ShopService $shopService)
    {
        $this->service = $shopService;
    }
    public function index()
    {
        $shops = Shop::with(['images','location'])->paginate(10);
        return $this->ok(
            __('shops sent'),
            $shops
        );
    }
    public function show(ShowShopRequest $request)
    {
        $shop = Shop::with(['images','location'])
            ->find($request->id);
        $user_id = $this->checkUserID($request);
        $products = Product::with(['images', 'category', 'shop'])
            ->where('shop_id', '=', $request->id)
            ->where('products.quantity', '>', 0)
            ->leftjoin('break_tables', function ($join) use ($user_id) {
                $join->on('products.id', '=', 'break_tables.product_id')
                    ->where('break_tables.user_id', '=', $user_id);
            })
            ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as is_favourite'))
            ->paginate(10);
        return $this->ok(
            __('shop details sent'),
            [
                'shop' => $shop,
                'products' => $products,
            ]
        );
    }
    public function store(StoreShopRequest $request)
    {
        $attributes = $request->validate($request->rules());
        $attributes['location_id'] = $this->location(json_decode($request->location, true));

        $shop = Shop::create($attributes);
        $images = $this->addImages($request->images, 'shop_id', $shop->id, 'shops');

        return $this->ok(
            __("category added"),
            [
                'shop' => $shop,
                'images' => $images
            ]
        );
    }
}
