<?php

namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Models\Category;
use App\Models\Image;
use App\Permissions\Abilities;
use App\Models\Product;
use Exception;
use App\Http\Requests\CategoryStoreRequest;
class CategoryController extends APIController
{
    public function index()
    {
        $categories = Category::with('images')->paginate(10);
        return $this->ok(
            __('categories sent'),
            $categories
        );
    }


    public function show(Request $request)
    {
        try{
            $category = Category::where('id', '=', $request->id)->with('images')->get()[0];
        }catch (Exception $e){
            return $this->error(
                __('category not found'),
                404
            );
        }
        
        $user_id = $this->checkUserID($request);
        $products = Product::where('category_id', '=', $request->id)
        ->with(['images','shop'])
        ->leftjoin('break_tables', function ($join) use ($user_id) {
            $join->on('products.id', '=', 'break_tables.product_id')
            ->where('break_tables.user_id', '=', $user_id);
        })
        ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as isFavourite'))
        ->paginate(10);
        //return $this->ok('',$category);
        return $this->ok(
            __('category details sent'),
            [
                'category' => $category,
                'products' => $products,
            ]
        );
    
        
    }




    public function store(CategoryStoreRequest $request)
    {
        if ($request->user()->tokenCan(Abilities::USER)) {
            return $this->error('unauthorized', 304);
        }
        $attributes = $request->validate($request->rules());
        $category = Category::create($attributes);
        
        $this->addImages($request->images, 'category_id', $category->id,'categories');
        return $this->ok(
            __("category added"),
            $category
        );
    }
}
