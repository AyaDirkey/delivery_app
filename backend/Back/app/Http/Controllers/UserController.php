<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Location;
use App\Models\Product;
use App\Models\BreakTable;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'shop_id'=>null,
        'category_id'=>null,
        'order_id'=>null,
        'location_id'=>null,
        'quantity'=>null,
    ];
    public function update(Request $request){
        $user=User::firstWhere('id',$request->user()->user_id);
        if(!is_null($request->data->first_name)){
            $user->first_name=$request->data->first_name;
        }
        if(!is_null($request->data->last_name)){
            $user->last_name=$request->data->last_name;
        }
        $locationAttributes=[
            $request->location->longitude,
            $request->location->langitude,
            $request->location->city,
            $request->location->street
        ];
        $id=Location::whereAll(['longitude','langitude','city','street'],$locationAttributes)->pluck('id');
        if(is_null($id)){
            $id=Location::create($locationAttributes)->pluck('id');
        }
        $user->location_id=$id;
        $user->save();
        return response()->json([
            'message'=>'profile udpated successfully',
            'data'=> $user
        ]);
    }
    
    public function favourites(Request $request){
        $user_id=$request->user()->user_id;
        $relations=BreakTable::whereAll(
            ['user_id','shop_id','category_id','order_id'],
            [$user_id,null,null,null]
        )->pluck('product_id');
        $products=Product::whereIn('id',$relations);
        if(is_null($products)){
            return response()->json([
                'message'=>'there is no products in this user favourite list'
            ]);
        }
        return response()->json([
            'message'=>'user favourite products sent successfully',
            'data'=>$products
        ]);
    }

    public function addFavourite(Request $request){
        $user_id=$request->user()->user_id;
        $product_id=$request->data->product_id;
        $check=BreakTable::firstWhere(
            ['user_id','shop_id','category_id','order_id','product_id'],
            [$user_id,null,null,null,$product_id]
        );
        if(!is_null($check)){
            return response()->json([
                'message'=> 'producte already in favourites'
            ]);
        }
        $attributes=self::DEFAULTS;
        $attributes['user_id']=$user_id;
        $attributes['product_id']=$product_id;
        BreakTable::create($attributes);
        return response()->json([
            'message'=> 'product is added to favourites'
        ]);
    }
    
    public function removeFavourite(Request $request){
        $user_id=$request->user()->user_id;
        $product_id=$request->data->product_id;
        $check=BreakTable::firstWhere(
            ['user_id','shop_id','category_id','order_id','product_id'],
            [$user_id,null,null,null,$product_id]
        );
        if(is_null($check)){
            return response()->json([
                'message'=> 'producte is not in favourites'
            ]);
        }
        $check->delete();
        return response()->json([
            'message'=> 'product removed from favourites'
        ]);
    }

    public function updateProfilePicture(Request $request){
    $request->validate([
        'profile_picture' => 'required|image|mimes:jpeg,png,jpg,gif|max:2048', 
    ]);
    $user = $request->user();
    if ($request->hasFile('profile_picture')) {
        $file = $request->file('profile_picture');
        $filename = time() . '_' . $file->getClientOriginalName(); 
        $path = $file->storeAs('profile_pictures', $filename, 'public'); 
        if ($user->profile_picture) {
            \Storage::disk('public')->delete($user->profile_picture);
        }
        $user->profile_picture = $path;
        $user->save();
    }
    return response()->json([
        'message' => 'Profile picture updated successfully',
        'profile_picture_url' => asset('storage/' . $user->profile_picture),
    ]);
}

    
}
