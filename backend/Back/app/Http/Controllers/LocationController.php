<?php

namespace App\Http\Controllers;
use Illuminate\Http\Request;
use App\Models\Location;
use App\Http\Controlers\AuthControllers;
use Illuminate\Support\Facades\Auth;
use App\Models\User;

class LocationController extends Controller
{
    public function store(Request $request) {
        $user = Auth::user();
        if (!$user) {
            return response()->json('Unauthorized', 401);
        }
        $request->validate([
            'street' => 'required',
            'area' => 'required',
        ]);
            $existingLocation = Location::where('street', $request->street)
                                    ->where('area', $request->area)
                                    ->first();
        if ($existingLocation) {
            if (!$user->locations->contains($existingLocation->id)) {
                $user->locations()->attach($existingLocation);
                return response()->json('Location already exists and is now associated with the user', 200);
            } else {
                return response()->json('Location is already associated with the user', 200);
            }
        }
            $location = Location::create([
            'street' => $request->street,
            'area' => $request->area,
        ]);
        $user->locations()->attach($location);
        return response()->json('Location added and associated with the user', 201);
    }
    

    public function update(Request $request, $id) {
        $user = Auth::user();
        if (!$user) {
            return response()->json('Unauthorized', 401);
        }
        $request->validate([
            'street' => 'required',
            'area' => 'required',
        ]);
        $existingLocation = Location::where('street', $request->street)
                                    ->where('area', $request->area)
                                    ->first();
    
        if ($existingLocation) {
            if (!$user->locations->contains($existingLocation->id)) {
                $user->locations()->attach($existingLocation);
                return response()->json('Location already exists and is now associated with the user', 200);
            } else {
                return response()->json('Location is already associated with the user', 200);
            }
        }
        $location = Location::find($id);
        if ($location) {
            $location->street = $request->street;
            $location->area = $request->area;
            $location->save();
                if (!$user->locations->contains($location->id)) {
                $user->locations()->attach($location);
            }
            return response()->json('Location updated and associated with the user', 200);
        } else {
            return response()->json('Location not found', 404);
        }
    }
    
}

    



