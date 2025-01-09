<?php

namespace App\Http\Controllers;

use App\Http\Requests\SearchRequest;
use App\Http\Requests\User\AddDriverRequest;
use App\Http\Requests\User\AddFavouriteRequest;
use App\Http\Requests\User\RemoveFavouriteRequest;
use App\Models\User;
use App\Models\Product;
use App\Models\Shop;
use Illuminate\Support\Facades\DB;
use App\Models\BreakTable;
use Illuminate\Http\Request;
use App\Http\Requests\User\UserUpdateRequest;
use Illuminate\Support\Facades\Hash;

class UserController extends APIController
{
    public const DEFAULTS = [
        'user_id' => null,
        'product_id' => null,
        'order_id' => null,
        'quantity' => null,
        'product_price' => null
    ];


    public function update(UserUpdateRequest $request)
    {
        $user = User::firstWhere('id', $request->user()->id);

        $attributes = $request->validate($request->rules());
        $attributes['location_id'] = $this->location(json_decode($request->location, true));
        if(!is_null($request->images)){
            $this->removeImages('user_id', $request->user()->id);
            $this->addImages($request->image, 'user_id', $request->user()->id, 'users');
        }
        User::where('id', $request->user()->id)->update($attributes);
        $user = User::with(['location','images'])
            ->firstWhere($request->id);
        return $this->ok(
            __('profile updated successfully'),
            $user
        );
    }



    public function favourites(Request $request)
    {
        $products = $request->user()->favourites;
        return $this->ok(
            __('favourite products sent'),
            $products
        );
    }


    public function addFavourite(AddFavouriteRequest $request)
    {
        $user_id = $request->user()->id;
        $product_id = $request->id;

        $check = BreakTable::where('user_id', $user_id)
            ->where('product_id', $product_id)
            ->first();
        if (!is_null($check)) {
            return $this->message(__('producte already in favourites'));
        }
        $attributes = self::DEFAULTS;
        $attributes['user_id'] = $user_id;
        $attributes['product_id'] = $product_id;
        BreakTable::create($attributes);
        return $this->message(__('product added to favourites'));
    }


    public function removeFavourite(RemoveFavouriteRequest $request)
    {
        $user_id = $request->user()->id;
        $product_id = $request->id;

        $check = BreakTable::where('user_id', $user_id)
            ->where('product_id', $product_id)
            ->first();

        if (is_null($check)) {
            return $this->message(__('producte is not in favourites'));
        }
        $check->delete();
        return $this->message(__('product removed from favourites'));
    }

    public function search(SearchRequest $request)
    {
        $keyword = '%' . $request->word . '%';
        $user_id = $this->checkUserID($request);

        $products = $products = Product::with(['images', 'category', 'shop'])
            ->where('products.quantity', '>', 0)
            ->where(function ($query) use ($keyword) {
                $query->where('name', 'like', $keyword)
                    ->orWhere('arabic_name', 'like', $keyword);
            })
            ->leftjoin('break_tables', function ($join) use ($user_id) {
                $join->on('products.id', '=', 'break_tables.product_id')
                    ->where('break_tables.user_id', '=', $user_id);
            })
            ->select('products.*', DB::raw('IF(break_tables.id IS NOT NULL, 1, 0) as is_favourite'))
            ->paginate(10);
        $shops = Shop::with('images')
            ->where('name', 'like', $keyword)
            ->orWhere('arabic_name', 'like', $keyword)
            ->paginate(10);

        return $this->ok(
            'Products and shops sent',
            [
                'products' => $products,
                'shops' => $shops
            ]
        );
    }

    public function addDriver(AddDriverRequest $request){
        $attributes = $request->validate($request->rules());
        $attributes['type'] = 'D';
        $attributes['password'] = Hash::make($attributes['password']);
        $user = User::create($attributes);
        $user->email_verified_at = now();
        $user->save();
        return $this->ok(
            'driver added successfully',
            $user
        );
    }
}
