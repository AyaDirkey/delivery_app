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

    public function show($id) {
        $category = Category::find($id);
        if ($category) {
            $products=Product::where('category_id',$id);
            return response()->json([
                'message' => 'category details sent',
                'data' => [
                    'name' => $category->name,
                    'products' => $products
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

    // public function update(Request $request, $id){
    //     if($request->user()->tokenCan(Abilities::User)){
    //         return response()->json([
    //             'message' => 'you are not authorized'
    //         ]);
    //     }
    //     try{
    //         $validated = $request->validate ([
    //             'name' => 'required|unique:categories,name',
    //         ]);
    //        Category::where('id' , $id)->update(['name' => $request->name]);
    //        return response()->json([
    //         'message' => 'category updated'
    //         ] , 200);
    //     }catch(Exception $e){
    //         return response()->json([
    //             'message' => "you can't change the Category name to another existing category name"
    //         ] , 500);
    //     }
    // }

    public function delete(Request $request, $id) {
        if (!$request->user()->tokenCan(Abilities::User)) {
            return response()->json([
                'message' => 'You are not authorized'
            ], 403);
        }
        $category = Category::find($id);
        if ($category) {
            Product::where('category_id', $id)->delete();
            $category->delete();
    
            return response()->json([
                'message' => 'Category and its related products have been deleted'
            ]);
        } else {
            return response()->json([
                'message' => 'Category not found'
            ], 404);
        }
    }
    
}
