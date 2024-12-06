<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Location;
use App\Models\Product;
use App\Models\BreakTable;
use Exception;
use Illuminate\Http\Request;
use Session;

class UserController extends Controller
{
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'order_id'=>null,
        'quantity'=>null,
    ];


    public function update(Request $request) {
        $user = User::firstWhere('id', $request->user()->id);

        if ($request->has('data.first_name')) {
            $user->first_name = $request->input('data.first_name');
        }
        if ($request->has('data.last_name')) {
            $user->last_name = $request->input('data.last_name');
        }

        $locationAttributes = [
            'longitude' => $request->data['location']['longitude'],
            'latitude' => $request->data['location']['latitude'],
            'city' => $request->data['location']['city'],
            'street' => $request->data['location']['street']
        ];
        $location = Location::firstOrCreate($locationAttributes);
        $user->location_id = $location->id;

        $request->validate([
            'profile_picture' => 'image|mimes:jpeg,png,jpg,gif|max:2048', 
        ]);
        // $user = $request->user();
        if ($request->hasFile('profile_picture')) {
            $file = $request->file('profile_picture');
            $filename = time() . '_' . $file->getClientOriginalName(); 
            $path = $file->storeAs('profile_pictures', $filename, 'public'); 
            if ($user->profile_picture) {
                Storage::disk('public')->delete($user->profile_picture);
            }
            $user->profile_picture = $path;
        }

        $user->save();
        return response()->json([
            'message' => __('profile updated successfully'),
            'data' => $user
        ]);
    }
    

    
    public function favourites(Request $request){
        $user_id=$request->user()->id;
        $relations = BreakTable::where('user_id', $user_id)
        ->whereNull('order_id')
        ->pluck('product_id');

        $products = Product::whereIn('id', $relations)->get();

        if(is_null($products)){
            return response()->json([
                'message' => __('there is no products in this user favourite list'),
            ]);
        }

        return response()->json([
            'message' => __('user favourite products sent successfully'),
            'data'=>$products
        ]);
    }


    public function addFavourite(Request $request){
        $user_id=$request->user()->id;
        $product_id=$request->data['product_id'];

        $check = BreakTable::where('user_id', $user_id) ->whereNull('order_id') ->where('product_id', $product_id) ->first();
        if(!is_null($check)){
            return response()->json([
                'message' => __('producte already in favourites'),
            ]);
        }
        $attributes=self::DEFAULTS;
        $attributes['user_id']=$user_id;
        $attributes['product_id']=$product_id;
        BreakTable::create($attributes);
        return response()->json([
            'message' => __('product added to favourites'),

        ]);
    }

    
    public function removeFavourite(Request $request){
        $user_id=$request->user()->id;
        $product_id = $request->input('data.product_id');

        $check = BreakTable::where('user_id', $user_id) ->whereNull('order_id') ->where('product_id', $product_id) ->first();

        if(is_null($check)){
            return response()->json([
                'message' => __('producte is not in favourites'),
            ]);
        }
        $check->delete();
        return response()->json([
            'message' => __('product removed from favourites'),

        ]);
    }

    public function change(Request $request){
        if(!in_array($request->data['locale'],['en','ar'])){
            return response()->json([
                'message' => __('language not supported'),
            ]);
        }
        Session::put('locale',$request->data['locale']);
        return response()->json([
            'message' => __('language changed successfully'),
        ]);
    }
}
