<?php

namespace App\Http\Controllers;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Laravel\Sanctum\PersonalAccessToken;
use App\Models\Category;
use App\Models\Product;
use App\Http\Requests\CategoryStoreRequest;
class CategoryController extends APIController
{
    public function index()
    {
        $categories = Category::paginate(10);

        return $this->ok(
            __('categories sent'),
            $categories
        );
    }


    public function show(Request $request)
    {
        $category = Category::find($request->data['id']);

        if($category){
            if ($request->hasHeader('Authorization')) { 
                $token = str_replace('Bearer ', '', $request->header('Authorization')); 
                $accessToken = PersonalAccessToken::findToken($token); 
                if ($accessToken) { 
                    Auth::setUser($accessToken->tokenable); 
                }
            }
            if(!Auth::user())$user_id=0;
            else $user_id=Auth::user()->id;
            $products = DB::table('products')
                    ->where('category_id','=',$request->data['id'])
                    ->leftjoin('break_tables', function($join) use ($user_id){
                        $join->on('products.id','=','break_tables.product_id')
                            ->where('break_tables.user_id', '=', $user_id);
                    })
                    ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as isFavourite'))
                    ->get();

            return $this->ok(
                __('category details sent'),
                [
                    'name' => $category->name,
                    'products' => $products,
                    'image_url' => $category->image,
                ]
            );
        }
        return $this->error(
            __('category not foung'),
            404
        );
    }




    public function store(CategoryStoreRequest $request)
    {
        $attributes = $request->validate($request->rules());
        $category = Category::create($attributes);
        return $this->ok(
            __("category added"),
            [
                'name' => $category->name,
            ]
        );
    }
}
