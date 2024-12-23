<?php
namespace App\Http\Controllers;
use App\Permissions\Abilities;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Symfony\Component\HttpFoundation\File\Exception\FileException;
use Illuminate\Http\Request;
use App\Http\Requests\ProductStoreRequest;
use App\Http\Requests\ProductUpdateRequest;
use App\Models\Product;
use App\Models\Shop;
use App\Models\Category;
use Laravel\Sanctum\PersonalAccessToken;
use Exception;

class ProductController extends APIController
{
    public function index(Request $request)
    {
        // Manually check for the Authorization header and set the user context 
        if ($request->hasHeader('Authorization')) { 
            $token = str_replace('Bearer ', '', $request->header('Authorization')); 
            $accessToken = PersonalAccessToken::findToken($token); 
            if ($accessToken) { 
                Auth::setUser($accessToken->tokenable); 
            }
        }
        if(!Auth::user())$user_id=0;
        else $user_id=$request->user()->id;
        $products = DB::table('products')
                    ->leftjoin('break_tables', function($join) use ($user_id){
                        $join->on('products.id','=','break_tables.product_id')
                            ->where('break_tables.user_id', '=', $user_id);
                    })
                    ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as isFavourite'))
                    ->paginate(10);
        //$products = Product::paginate(10);
        return $this->ok(
            __('products sent'),
            $products
        );
    }




    public function show(Request $request)
    {
        $product = Product::find($request->input('data.id'));
        $shop = Shop::find($product->shop_id);
        $category = Category::find($product->category_id);

        return $this->ok(
            __('product details sent'),
            [
                'product' => $product,
                'shop_name' => $shop->name,
                'category_name' => $category->name,
            ]
        );
    }




    public function store(ProductStoreRequest $request)
    {
        if($request->user()->tokenCan(Abilities::USER)){
            return $this->error('unauthorized',304);
        }

        $attributes=$request->validate($request->rules());
        $shop = Shop::where('name', $request->input('shop_name'))->first();
        $category = Category::where('name', $request->input('category_name'))->first();
        $attributes['shop_id']=$shop->id;
        $attributes['category_id']=$category->id;
        $product = Product::create($attributes);
        $this->addImages($request->images,'product_id',$product->id);
        return $this->ok(
            __('product added'),
            [
                'product' => $product,
                'shop_name' => $shop,
                'category_name' => $category
            ]
        );
        
    }



    public function update(ProductUpdateRequest $request)
    {
        $attributes=$request->validate($request->rules());
        $this->removeImages('product_id',$request->id);
        $this->addImages($request->images,'product_id',$request->id);
        $product = Product::where('product_id',$request->id)->update($attributes);
        return $this->ok(
            __('product updated successfully'),
            $product
        );
    }




    public function destroy(Request $request)
    {
        $product = Product::firstWhere('id', $request->product_id);

        $this->removeImages('product_id', $product->id);
        $product->delete();

        return $this->message(__('product deleted'));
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
