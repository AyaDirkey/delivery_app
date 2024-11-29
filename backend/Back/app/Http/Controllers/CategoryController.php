<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Category;
use App\Models\Product;
use App\Permissions\Abilities;
use Exception;
class CategoryController extends Controller
{
    public function index() {
        $categories = Category::paginate(10);
        return response()->json([
            'message' => 'categories sent',
            'data' => $categories
            ] , 200);
    }

    public function show(Request $request) {
        $category = Category::find($request->data['id']);
        if ($category) {
            $data=Product::all();
            $products=[];
            foreach($data as $product){
                if($product->category_id != $request->data['id'])continue;
                array_push($products,$product);
            }
            return response()->json([
                'message' => 'category details sent',
                'data' => [
                    'name' => $category->name,
                    'products' => $products,
                    'image_url' => $category->image ? $category->image : 'Image not available'
                    ]
                ] , 200);
        } else  {
            return response()->json([
                'message' => 'Category not found'
            ]);
        }
    }

    public function store(Request $request)  {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message' => 'you are not authorized'
            ]);
        }
        try {
            $validated = $request->validate ([
                'name' => 'required|unique:categories,name'
            ]);
            $category = new Category();
            $category->name = $request->name;
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;
                try {
                    $file->storeAs('public/categories', $filename);
                } catch (\Exception $e) {
                    dd($e);
                }
                $category->image = $filename;
            }
            $category->save();
            return response()->json([
                'message' => 'category added'
                ] , 201);
        }catch(Exception $e){
            return response()->json([
                'message' => 'there is already a category with this name'
            ] , 500);
        }
    }

    
}
