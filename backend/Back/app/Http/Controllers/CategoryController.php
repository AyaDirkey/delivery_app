<?php

namespace App\Http\Controllers;
use App\Http\Requests\Categories\ShowCategoryRequest;
use Illuminate\Support\Facades\DB;
use App\Models\Category;
use App\Permissions\Abilities;
use App\Models\Product;
use App\Http\Requests\Categories\StoreCategoryRequest;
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


    public function show(ShowCategoryRequest $request)
    {

        $category = Category::where('id', '=', $request->id)->with('images')->get()[0];

        $user_id = $this->checkUserID($request);
        $products = Product::with(['images', 'shop'])
            ->where('category_id', '=', $request->id)
            ->where('products.quantity', '>', 0)
            ->leftjoin('break_tables', function ($join) use ($user_id) {
                $join->on('products.id', '=', 'break_tables.product_id')
                    ->where('break_tables.user_id', '=', $user_id);
            })
            ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as is_favourite'))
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




    public function store(StoreCategoryRequest $request)
    {
        $attributes = $request->validate($request->rules());
        $category = Category::create($attributes);

        $images = $this->addImages($request->images, 'category_id', $category->id, 'categories');
        return $this->ok(
            __("category added"),
            [
                'category' => $category,
                'images' => $images
            ],
            1
        );
    }
}
