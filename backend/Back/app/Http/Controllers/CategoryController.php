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

    public function index()
    {
        $categories = Category::paginate(10);
        return response()->json([
            'message' => 'categories sent',
            'data' => $categories
        ], 200);
    }


    public function show(Request $request)
    {
        $category = Category::find($request->data['id']);
        if ($category) {
            $products = Product::where('category_id', $request->data['id'])->get();
            return response()->json([
                'message' => 'category details sent',
                'data' => [
                    'name' => $category->name,
                    'products' => $products,
                    'image_url' => $category->image,
                ]
            ], 200);
        } else {
            return response()->json([
                'message' => 'category not found'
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
                'name' => 'required|unique:categories,name',
                'image' => 'required|file|image|max:2048',
            ]);
            if ($validator->fails()) {
                return response()->json([
                    'message' => 'validation failed',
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
                        'message' => 'something happened while uploading image',
                        'details' => $e->getMessage()
                    ], 500);
                }
                $category->image = $filename;
            }
            $category->save();
            return response()->json([
                'message' => 'category added',
                'data' => [
                    'name' => $category->name,
                ]
            ], 200);

        } catch (Exception $e) {
            return response()->json([
                'message' => 'an error occurred while creating category',
                'details' => $e->getMessage()
            ], 500);
        }
    }



}
