<?php
namespace App\Http\Controllers;
use App\Permissions\Abilities;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\File;
use Symfony\Component\HttpFoundation\File\Exception\FileException;
use Illuminate\Http\Request;
use App\Models\Product;

class ProductController extends Controller
{
    public function index(){
        $products = Product::paginate(10);
        if($products){
            return response()->json($products , 200);
        }else{
            return response()->json('no products');
        }
    }

    public function show($id){
        $product = Product::find($id);
        if($product){
            return response()->json($product , 200);
        }else{
            return response()->json('Product not found');
        }
    }

    public function store(Request $request){
        /// shouldn't have dd!! also different from update! needs to be checked
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                "you're not authorized"
            ]);
        }
        Validator::make($request->all(),[
            'name' => 'required',
            'image' => 'required',
            'price' => 'required|numeric',
            'quantity' => 'required|numeric',
            'category_id' => 'sometimes|numeric',
            'shop_id' => 'required|numeric',
        ]);

        $product = new Product();
        $product->name = $request->name;
        $product->price = $request->price;
        $product->quantity = $request->quantity;
        $product->category_id = $request->category_id;
        $product->shop_id = $request->shop_id;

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
        return response()->json('product added' , 201);
    }

    public function update($id , Request $request){
        Validator::make($request->all(),[
            'name' => 'required|string|max:255',
            'price' => 'required|numeric',
            'quantity' => 'required|numeric',
            'category_id' => 'required|numeric',
            'shop_id' => 'required|numeric',
            'image' => 'nullable|file|image|max:2048',
        ]);

        $product = Product::find($id);
        if($product){
            $product->name = $request->name;
            $product->price = $request->price;
            $product->quantity = $request->quantity;
            $product->category_id = $request->category_id;
            $product->shop_id = $request->shop_id;
    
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
            return response()->json('product updated');
        }
    }

    public function delete($id){
        $product = Product::find($id);
        $image_path = storage_path('app/public/products/' . $product->image);
        if($product) {
                if(file_exists($image_path)){
                    unlink($image_path); 
                }
            $product->delete();
            return response()->json('product is deleted');
        }
        else{
            return response()->json('product not found');
        }
    }

    public function search($name){
        /// needs to be changed
        if($name){
        return Product::where("name",$name)->get();
        }else{
            return response()->json(['message' => 'No Shops found'], 404);
        }
    }
    
    
}