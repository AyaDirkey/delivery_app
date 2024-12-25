<?php

namespace App\Http\Controllers;

use App\Http\Requests\User\AddFavouriteRequest;
use App\Http\Requests\User\RemoveFavouriteRequest;
use App\Models\User;
use App\Models\BreakTable;
use Illuminate\Http\Request;
use App\Http\Requests\User\UserUpdateRequest;

class UserController extends APIController
{
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'order_id'=>null,
        'quantity'=>null,
        'product_price'=>null
    ];


    public function update(UserUpdateRequest $request) {
        $user = User::firstWhere('id', $request->user()->id);

        $attributes=$request->validate($request->rules());
        $attributes['location_id']=$this->location($request->location);
        $this->removeImages('user_id',$request->user()->id);
        $blah = $this->addImages($request->image, 'user_id',$request->user()->id,'users');
        User::where('id',$request->user()->id)->update($attributes);
        $user=User::find($request->id);
        return $this->ok(
            __('profile updated successfully'),
            $user
        );
    }
    

    
    public function favourites(Request $request){
        $products=$request->user()->favourites;
        return $this->ok(
            __('favourite products sent'),
            $products
        );
    }


    public function addFavourite(AddFavouriteRequest $request){
        $user_id=$request->user()->id;
        $product_id=$request->id;

        $check = BreakTable::where('user_id', $user_id)
        ->where('product_id', $product_id) 
        ->first();
        if(!is_null($check)){
            return $this->message(__('producte already in favourites'));
        }
        $attributes=self::DEFAULTS;
        $attributes['user_id']=$user_id;
        $attributes['product_id']=$product_id;
        BreakTable::create($attributes);
        return $this->message(__('product added to favourites'),);
    }

    
    public function removeFavourite(RemoveFavouriteRequest $request){
        $user_id=$request->user()->id;
        $product_id = $request->id;

        $check = BreakTable::where('user_id', $user_id)
        ->where('product_id', $product_id) 
        ->first();

        if(is_null($check)){
            return $this->message(__('producte is not in favourites'));
        }
        $check->delete();
        return $this->message(__('product removed from favourites'));
    }
}
