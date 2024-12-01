<?php

namespace App\Http\Controllers;
use Illuminate\Support\Facades\Validator;
use App\Permissions\Abilities;
use Illuminate\Http\Request;
use App\Models\Shop;
use App\Models\Product;
use App\Models\Location;
use Exception;
class ShopController extends Controller
{
    
    public function shops(){
        $shops = Shop::paginate(10);
        return response()->json([
            'message' => 'shops sent',
            'data' => $shops
            ] , 200);
    }


    public function show_shop(Request $request){
        $shop = Shop::find($request->data['id']);
        if ($shop) {
            $products = Product::where('shop_id', $request->data['id'])->get();
            return response()->json([
                'message' => 'shop details sent ',
                'data' => [
                    'shop_name' => $shop->name,
                    'shopDeliveryPrice' => $shop->delivery_price,
                    'products' => $products,
                    'image_url' => $shop->image,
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
    

    public function add_shop(Request $request){

        if (!$request->user()->tokenCan(Abilities::Admin)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }

        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|unique:shops,name',
                'image' => 'file|image|max:2048',
                'location.longitude' => 'required|numeric',
                'location.langitude' => 'required|numeric',
                'location.city' => 'required|string',
                'location.street' => 'required|string',
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => 'Validation failed',
                    'errors' => $validator->errors()
                ], 400);
            }
            $locationAttributes = [
                'longitude' => $request->location['longitude'],
                'langitude' => $request->location['langitude'],
                'city' => $request->location['city'],
                'street' => $request->location['street']
            ];
            $location = Location::firstOrCreate($locationAttributes);
            $shop = new Shop();
            $shop->name = $request->input('name');
            $shop->location_id = $location->id;
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;
                try {
                    $file->storeAs('public/shops', $filename);
                } catch (Exception $e) {
                    return response()->json([
                        'message' => 'something happen while upload image',
                        'details' => $e->getMessage()
                    ], 500);
                }
                $shop->image = $filename;
            }
            $shop->save();
            return response()->json([
                'message' => 'Shop Added',
                'date' => [
                    'name' => $shop->name,
                    'location' => $location
                ]
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                'message' => 'An error occurred while creating the shop',
                'details' => $e->getMessage()
            ], 500);
        }
    }


}
