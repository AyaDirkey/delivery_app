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

class ProductController extends Controller
{
    public function index(){
        $products = Product::paginate(10);
        if($products){
            return response()->json([
                'message' => 'products sent',
                'data' => $products
                ] , 200);
        }else{
            return response()->json([
                'message' =>'no products'
            ]);
        }
    }

    public function show(Request $request) {
        $product = Product::find($request->input('data.id'));
        if ($product) {
            $shop = Shop::find($product->shop_id);
            $category = Category::find($product->category_id);
            return response()->json([
                'message' => 'Product details sent',
                'data' => [
                    'product_name' => $product->name,
                    'shop_name' => $shop ? $shop->name : 'Shop not found',
                    'category_name' => $category ? $category->name : 'Category not found',
                    'price' => $product->price,
                    'quantity' => $product->quantity,
                    'discount' => $product->discount,
                    'image_url' => $product->image ? $product->image : 'Image not available'
                ]
            ], 200);
        } else {
            return response()->json([
                'message' => 'Product not found'
            ], 400);
        }
    }
    

    public function store(Request $request){
        if ($request->user()->tokenCan(Abilities::User)) {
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
            'discount' => 'sometimes|numeric|between:10,70', 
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
                'message' => 'Shop not found'
            ], 404);
        }
        if (is_null($category)) {
            return response()->json([
                'message' => 'Category not found'
            ], 404);
        }
        $product = new Product();
        $product->name = $request->input('name');
        $product->price = $request->input('price');
        $product->quantity = $request->input('quantity');
        $product->category_id = $category->id;
        $product->shop_id = $shop->id;
    
        if ($request->has('discount')) {
            $product->discount = $request->input('discount');
        }
    
        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;
            try {
                $file->storeAs('public/products', $filename);
            } catch (\Exception $e) {
                dd($e);
            }
            $product->image = $filename;
        }
        $product->save();
        return response()->json([
            'message' => 'Product added',
            'data' => [
                'product' => $product,
                'shop_name' => $shop->name,
                'category_name' => $category->name
            ]
        ], 201);
    }

    public function update(Request $request){
        if ($request->user()->tokenCan(Abilities::User)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }
        $product = Product::find($request->input('data.id'));
        if (is_null($product)) {
            return response()->json([
                'message' => 'Product not found'
            ], 404);
        }
        $validator = Validator::make($request->all(), [
            'data.name' => 'sometimes|string|max:255',
            'data.price' => 'sometimes|numeric',
            'data.quantity' => 'sometimes|numeric',
            'image' => 'nullable|file|image|max:2048',
            'data.discount' => 'sometimes|numeric|between:10,70' 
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
            } catch (\Exception $e) {
                dd($e);
            }
            $product->image = $filename;
        }
        $product->save();
        return response()->json([
            'message' => 'Product updated',
            'data' => $product
        ], 200);
    }
    

    public function delete(Request $request) {
        if ($request->user()->tokenCan(Abilities::User)) {
            if ($request->user()->id != $request->data['product_id']) {
                return response()->json([
                    'message' => "you're not authorized"
                ]);
            }
        }
        $product = Product::firstWhere('id', $request->data['product_id']);
        if (is_null($product)) {
            return response()->json([
                'message' => 'Product not found'
            ]);
        }
        $product_id = $product->id;
        $image_path = storage_path('app/public/products/' . $product->image);
            if (!empty($product->image) && file_exists($image_path) && is_file($image_path)) {
            unlink($image_path);
        }
        $product->delete();
        return response()->json([
            'message' => 'product deleted'
        ]);
    }
    

    public function search(Request $request) {
        $keyword = '%' . $request->input('data.name') . '%';
        $products = Product::where('name', 'like', $keyword)->get();
        $shops = Shop::where('name', 'like', $keyword)->get();
        if (!$products->isEmpty() || !$shops->isEmpty()) {
            $productsWithShops = $products->map(function ($product) {
                $product->shop = Shop::find($product->shop_id);
                return $product;
            });
            return response()->json([
                'message' => 'Products and shops sent',
                'data' => [
                    'products' => $productsWithShops,
                    'shops' => $shops
                ]
            ], 200);
        }
        return response()->json([
            'message' => 'No products or shops found'
        ], 400);
    }
}