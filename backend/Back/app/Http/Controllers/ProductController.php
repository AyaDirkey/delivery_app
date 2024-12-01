<?php
namespace App\Http\Controllers;
use App\Permissions\Abilities;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\File;
use Symfony\Component\HttpFoundation\File\Exception\FileException;
use Illuminate\Http\Request;
use App\Models\Product;
use App\Models\Shop;
use App\Models\Category;
use Illuminate\Support\Arr;
use Exception;

class ProductController extends Controller
{
    public function index()
    {
        $products = Product::paginate(10);
        if ($products) {
            return response()->json([
                'message' => 'products sent',
                'data' => $products
            ], 200);
        } else {
            return response()->json([
                'message' => 'no products found'
            ]);
        }
    }



    public function show(Request $request)
    {
        $product = Product::find($request->input('data.id'));
        if ($product) {
            $shop = Shop::find($product->shop_id);
            $category = Category::find($product->category_id);
            return response()->json([
                'message' => 'product details sent',
                'data' => [
                    'product_name' => $product->name,
                    'shop_name' => $shop->name,
                    'category_name' => $category->name,
                    'price' => $product->price,
                    'quantity' => $product->quantity,
                    'discount' => $product->discount,
                    'image_url' => $product->image
                ]
            ], 200);
        } else {
            return response()->json([
                'message' => 'product not found'
            ], 400);
        }
    }



    public function store(Request $request)
    {
        if (!$request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'required',
            'image' => 'required|file|image|max:2048',
            'price' => 'required|numeric',
            'quantity' => 'required|numeric',
            'category_name' => 'required|string',
            'shop_name' => 'required|string',
            'discount' => 'required|numeric|between:0,100',
        ]);
        if ($validator->fails()) {
            return response()->json([
                'message' => 'Validation failed',
                'errors' => $validator->errors()
            ], 400);
        }
        $shop = Shop::where('name', $request->input('shop_name'))->first();
        $category = Category::where('name', $request->input('category_name'))->first();
        if (is_null($shop)) {
            return response()->json([
                'message' => 'shop not found'
            ], 404);
        }
        if (is_null($category)) {
            return response()->json([
                'message' => 'category not found'
            ], 404);
        }
        $product = new Product();
        $product->name = $request->input('name');
        $product->price = $request->input('price');
        $product->quantity = $request->input('quantity');
        $product->discount = $request->input('discount');
        $product->category_id = $category->id;
        $product->shop_id = $shop->id;
        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;
            try {
                $file->storeAs('public/products', $filename);
            } catch (Exception $e) {
                return response()->json([
                    'message' => 'something happened while uploading image',
                    'data' => $e->getMessage()
                ]);
            }
            $product->image = $filename;
        }
        $product->save();
        return response()->json([
            'message' => 'product added successfully',
            'data' => [
                'product' => $product,
                'shop_name' => $shop->name,
                'category_name' => $category->name
            ]
        ], 201);
    }



    public function update(Request $request)
    {
        if (!$request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }
        $product = Product::find($request->input('data.id'));
        if (is_null($product)) {
            return response()->json([
                'message' => 'product not found'
            ], 404);
        }
        $validator = Validator::make($request->all(), [
            'data.name' => 'sometimes|string|max:255',
            'data.price' => 'sometimes|numeric',
            'data.quantity' => 'sometimes|numeric',
            'image' => 'nullable|file|image|max:2048',
            'data.discount' => 'sometimes|numeric|between:0,100'
        ]);
        if ($validator->fails()) {
            return response()->json([
                'message' => 'Validation failed',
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
            if ($product->image) {
                $path = storage_path('app/public/products/' . $product->image);
                if (File::exists($path)) {
                    File::delete($path);
                }
            }
            $file = $request->file('image');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;

            try {
                $file->storeAs('public/products', $filename);
            } catch (Exception $e) {
                return response()->json([
                    'message' => 'something happened while uploading image',
                    'data' => $e->getMessage()
                ]);
            }
            $product->image = $filename;
        }
        $product->save();
        return response()->json([
            'message' => 'product updated',
            'data' => $product
        ], 200);
    }



    public function destroy(Request $request)
    {
        if (!$request->user()->tokenCan(Abilities::USER)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }
        $product = Product::firstWhere('id', $request->data['product_id']);
        if (is_null($product)) {
            return response()->json([
                'message' => 'product not found'
            ]);
        }
        $image_path = storage_path('app/public/products/' . $product->image);
        if (!empty($product->image) && file_exists($image_path) && is_file($image_path)) {
            unlink($image_path);
        }
        $product->delete();
        return response()->json([
            'message' => 'product deleted'
        ]);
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
