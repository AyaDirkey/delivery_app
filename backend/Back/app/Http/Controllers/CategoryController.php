<?php

namespace App\Http\Controllers;
use Illuminate\Support\Facades\Validator;
use Illuminate\Http\Request;
use App\Models\Category;
use App\Models\Product;
use App\Permissions\Abilities;
use Exception;
class CategoryController extends Controller
{
    
    public function categories() {
        $categories = Category::paginate(10);
        return response()->json([
            'message' => 'categories sent',
            'data' => $categories
            ] , 200);
    }


    public function show_category(Request $request) {
        $category = Category::find($request->data['id']);
        if ($category) {
            $products = Product::where('category_id', $request->data['id'])->get();
            return response()->json([
                'message' => 'category details are sent',
                'data' => [
                    'name' => $category->name,
                    'products' => $products,
                    'image_url' =>  $category->image ,
                    ]
                ] , 200);
        } else  {
            return response()->json([
                'message' => 'Category not found'
            ]);
        }
    }



    public function add_category(Request $request) {
        if (!$request->user()->tokenCan(Abilities::Admin)) {
            return response()->json([
                'message' => "you're not authorized"
            ], 403);
        }
        try {
            $validator = Validator::make($request->all(), [
                'name' => 'required|unique:categories,name',
                'image' => 'required|file|image|max:2048',
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => 'Validation failed',
                    'errors' => $validator->errors()
                ], 400);
            }
            $category = new Category();
            $category->name = $request->input('name');
            if ($request->hasFile('image')) {
                $file = $request->file('image');
                $ext = $file->getClientOriginalExtension();
                $filename = time() . '.' . $ext;
                try {
                    $file->storeAs('public/categories', $filename);
                } catch (Exception $e) {
                    return response()->json([
                        'message' => 'something happen while upload image',
                        'details' => $e->getMessage()
                    ], 500);
                }
                $category->image = $filename;
            }
            $category->save();
            return response()->json([
                'message' => 'Category Added',
                'date' => [
                    'name' => $category->name,
                ]
            ], 200);
    
        } catch (Exception $e) {
            return response()->json([
                'message' => 'An error occurred while creating the category',
                'details' => $e->getMessage()
            ], 500);
        }
    }
    

    
}
