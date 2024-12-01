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

    public function index()
    {
        $shops = Shop::paginate(10);
        return response()->json([
            'message' => 'shops sent',
            'data' => $shops
        ], 200);
    }


    public function show(Request $request)
    {
        $shop = Shop::find($request->data['id']);
        if ($shop) {
            $products = Product::where('shop_id', $request->data['id'])->get();
            return response()->json([
                'message' => 'shop details sent ',
                'data' => [
                    'shop_name' => $shop->name,
                    'products' => $products,
                    'image_url' => $shop->image
                ]
            ], 200);
        } else {
            return response()->json([
                'message' => 'shop not found'
            ]);
        }
    }


    public function store(Request $request)
    {

        if (!$request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }

        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|unique:shops,name',
                'image' => 'file|image|max:2048',
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => 'Validation failed',
                    'errors' => $validator->errors()
                ], 400);
            }
            $shop = new Shop();
            $shop->name = $request->input('name');
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;
                try {
                    $file->storeAs('public/shops', $filename);
                } catch (Exception $e) {
                    return response()->json([
                        'message' => 'something happened while uploading image',
                        'data' => $e->getMessage()
                    ], 500);
                }
                $shop->image = $filename;
            }
            $shop->save();
            return response()->json([
                'message' => 'shop added',
                'data' => [
                    'name' => $shop->name,
                ]
            ], 200);
        } catch (Exception $e) {
            return response()->json([
                'message' => 'an error occurred while creating shop',
                'data' => $e->getMessage()
            ], 500);
        }
    }


}
