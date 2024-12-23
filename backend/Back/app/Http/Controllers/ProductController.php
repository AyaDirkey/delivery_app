<?php
namespace App\Http\Controllers;
use App\Permissions\Abilities;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\File\Exception\FileException;
use Illuminate\Http\Request;
use App\Http\Requests\ProductStoreRequest;
use App\Models\Product;
use App\Models\Shop;
use App\Models\Category;
use Laravel\Sanctum\PersonalAccessToken;
use Exception;

class ProductController extends APIController
{
    public function index(Request $request)
    {
        // Manually check for the Authorization header and set the user context 
        if ($request->hasHeader('Authorization')) { 
            $token = str_replace('Bearer ', '', $request->header('Authorization')); 
            $accessToken = PersonalAccessToken::findToken($token); 
            if ($accessToken) { 
                Auth::setUser($accessToken->tokenable); 
            }
        }
        if(!Auth::user())$user_id=0;
        else $user_id=$request->user()->id;
        $products = DB::table('products')
                    ->leftjoin('break_tables', function($join) use ($user_id){
                        $join->on('products.id','=','break_tables.product_id')
                            ->where('break_tables.user_id', '=', $user_id);
                    })
                    ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as isFavourite'))
                    ->get();
        //$products = Product::paginate(10);
        return $this->ok(
            __('products sent'),
            $products
        );
    }




    public function show(Request $request)
    {
        $product = Product::find($request->input('data.id'));
        $shop = Shop::find($product->shop_id);
        $category = Category::find($product->category_id);

        return $this->ok(
            __('product details sent'),
            [
                'product_name' => $product->name,
                'shop_name' => $shop->name,
                'category_name' => $category->name,
                'price' => $product->price,
                'quantity' => $product->quantity,
                'discount' => $product->discount,
                'image_url' => $product->image
            ]
        );
    }




    public function store(ProductStoreRequest $request)
    {
        try {
            $attributes=$request->validate($request->rules());
            /*if ($attributes->fails()) {
                return response()->json([
                    'message' => __("Validation failed"),
                    'errors' => $validator->errors()
                ], 400);
            }*/

            $shop = Shop::where('name', $request->input('shop_name'))->first();
            $category = Category::where('name', $request->input('category_name'))->first();
            if (is_null($shop)) {
                return $this->error(
                    __("shop not found"),
                    404
                );
            }
            if (is_null($category)) {
                return $this->error(
                    __("category not found"),
                    404
                );
            }

            $product = Product::create($attributes);
            
            $file = $request->file('image');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;
            $file->storeAs('public/products', $filename);
            $product->image = $filename;

            $product->save();
            return $this->ok(
                __('product added'),
                [
                    'product' => $product,
                    'shop_name' => $shop->name,
                    'category_name' => $category->name
                ]
            );
        } catch (Exception $e) {
            return $this->error(
                $e->getMessage(),
                500
            );
        }
    }



    public function update(Request $request)
    {
        $product = Product::find($request->input('data.id'));

        try {
            $validator = Validator::make($request->all(), [
                'data.name' => 'sometimes|string|max:255',
                'data.price' => 'sometimes|numeric',
                'data.quantity' => 'sometimes|numeric',
                'image' => 'nullable|image|mimes:jpg,png,jpeg,gif,svg|max:2048',
                'data.discount' => 'sometimes|numeric|between:0,100'
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => __("Validation failed"),
                    'errors' => $validator->errors()
                ], 400);
            }

            if ($request->has('data.name')) {
                $product->name = $request->input('data.name');
            }
            if ($request->has('data.price')) {
                $product->price = $request->input('data.price');
            }
            if ($request->has('data.quantity')) {
                $product->quantity = $request->input('data.quantity');
            }
            if ($request->has('data.discount')) {
                $product->discount = $request->input('data.discount');
            }

            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;

                if ($product->image) {
                    $path = storage_path('app/public/products/' . $product->image);
                    if (File::exists($path)) {
                        File::delete($path);
                    }
                }

                $file->storeAs('public/products', $filename);
                $product->image = $filename;
            }

            $product->save();
            return $this->ok(
                __('product updated'),
                $product
            );
        } catch (Exception $e) {
            return response()->json([
                'message' => __('an error occurred while updating product'),
                'data' => $e->getMessage()
            ], 500);
        }
    }




    public function destroy(Request $request)
    {
        $product = Product::firstWhere('id', $request->data['product_id']);

        $image_path = storage_path('app/public/products/' . $product->image);
        if (!empty($product->image) && file_exists($image_path) && is_file($image_path)) {
            unlink($image_path);
        }

        $product->delete();

        return $this->message(__('product deleted'));
    }


    // public function filter_search(Request $request) {
    //     $keyword = '%' . $request->input('data.name') . '%';

    //     $products = Product::where('name', 'like', $keyword)->get('name');
    //     $shops = Shop::where('name', 'like', $keyword)->get('name');

    //         return response()->json([
    //             'message' => 'Products and shops sent',
    //             'data' => [
    //                 'products' => $products,
    //                 'shops' => $shops
    //             ]
    //         ], 200);

    //     return response()->json([
    //         'message' => 'no products or shops found'
    //     ], 400);
    // }


}
