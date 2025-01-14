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
        $shops = $this->service->index();
        return $this->ok(
            __('shops sent'),
            $shops
        );
    }
    public function show(ShowShopRequest $request)
    {
        $user_id = $this->checkUserID($request);
        $data = $this->service->show($request, $user_id);
        return $this->ok(
            __('shop details sent'),
            $data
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
