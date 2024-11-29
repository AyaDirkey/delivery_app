<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\Location;
use App\Models\Product;
use App\Models\BreakTable;
use Exception;
use Illuminate\Http\Request;

class UserController extends Controller
{
    public const DEFAULTS=[
        'user_id'=>null,
        'product_id'=>null,
        'order_id'=>null,
        'quantity'=>null,
    ];

    public function update(Request $request)
    {
        $user = User::firstWhere('id', $request->user()->id);
        if ($request->has('data.first_name')) {
            $user->first_name = $request->input('data.first_name');
        }
        if ($request->has('data.last_name')) {
            $user->last_name = $request->input('data.last_name');
        }
        $locationAttributes = [
            'longitude' => $request->location['longitude'],
            'latitude' => $request->location['latitude'],
            'city' => $request->location['city'],
            'street' => $request->location['street']
        ];
        $location = Location::firstOrCreate($locationAttributes);
        $user->location_id = $location->id;
        if ($request->hasFile('profile_picture')) {
            $file = $request->file('profile_picture');
            $ext = $file->getClientOriginalExtension();
            $filename = time() . '.' . $ext;
            try {
                $file->storeAs('public/profile_pictures', $filename);
                $user->profile_picture = $filename;
            } catch (Exception $e) {
                return response()->json([
                    'message' => 'Error storing image',
                    'details' => $e->getMessage()
                ], 500);
            }
        }
        $user->save();
        return response()->json([
            'message' => 'Profile updated successfully',
            'data' => $user
        ]);
    }
    
    
    public function favourites(Request $request){
        $user_id=$request->user()->id;
        $relations=BreakTable::whereAll(
            ['user_id','order_id'],
            [$user_id,null]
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
        $user_id=$request->user()->id;
        $product_id=$request->data->product_id;
        $check=BreakTable::firstWhere(
            ['user_id','order_id','product_id'],
            [$user_id,null,$product_id]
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
            ['user_id','order_id','product_id'],
            [$user_id,null,$product_id]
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
