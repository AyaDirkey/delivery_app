<?php

namespace App\Http\Controllers;

use App\Permissions\Abilities;
use Illuminate\Http\Request;
use App\Models\Shop;
use App\Models\Product;
use App\Models\Location;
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
        if ($shop) {
            $products = Product::where('shop_id', $request->data['id'])->get();
            return response()->json([
                'message' => 'shop details sent ',
                'data' => [
                    'shopName' => $shop->name,
                    'shopDeliveryPrice' => $shop->delivery_price,
                    'products' => $products,
                    'image_url' => $shop->image ? $shop->image : 'Image not available',
                    'location' => [
                        'longitude' => $shop->location->longitude,
                        'langitude' => $shop->location->langitude,
                        'city' => $shop->location->city,
                        'street' => $shop->location->street
                    ]
                ]
            ], 200);
        } else {
            return response()->json([
                'message' => 'Shop not found'
            ]);
        }
    }
    

    public function store(Request $request){
        if ($request->user()->tokenCan(Abilities::User)) {
            return response()->json([
                'message' => 'you are not authorized'
            ], 403);
        }
        try {
            $validated = $request->validate([
                'name' => 'required|unique:shops,name',
                'location.longitude' => 'required|numeric',
                'location.langitude' => 'required|numeric',
                'location.city' => 'required|string',
                'location.street' => 'required|string',
            ]);
            $locationAttributes = [
                'longitude' => $request->location['longitude'],
                'langitude' => $request->location['langitude'],
                'city' => $request->location['city'],
                'street' => $request->location['street']
            ];
            $location = Location::firstOrCreate($locationAttributes);
            $shop = new Shop();
            $shop->name = $request->name;
            $shop->location_id = $location->id;
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;
                try {
                    $file->storeAs('public/shops', $filename);
                } catch (Exception $e) {
                    return response()->json([
                        'message' => 'Error storing image',
                        'details' => $e->getMessage()
                    ], 500);
                }
                $shop->image = $filename;
            }
            $shop->save();
            return response()->json('Shop Added', 201);
        } catch (Exception $e) {
            return response()->json([
                'message' => 'An error occurred while creating the shop',
                'details' => $e->getMessage()
            ], 500);
        }
    }


}
