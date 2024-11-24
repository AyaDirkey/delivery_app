<?php

namespace App\Http\Controllers;

use App\Http\Requests\LoginUserRequest;
use App\Http\Requests\RegisterUserRequest;
use Exception;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Permissions\Abilities;
class AuthController extends Controller
{
    public function login(LoginUserRequest $request)
    {
        $attributes=$request->validate($request->rules());

        if(!Auth::attempt($attributes))
        {
            return response()->json('Invalid credentials');
        }

        $user = User::firstWhere('number',$attributes['number']);
        $abilities=Abilities::getAbilities($user);
        return response()->json([
            'message' => 'login succesfully',
            'token' => $user->createToken
            ('API token',
            $abilities,
            now()->addMonth()
            )->plainTextToken
        ]);
    }

    public function logout(Request $request)
    {
        if($request->user()->tokenCan(Abilities::User)){
            return response()->json([
                'message'=>"can't logout"
            ]);
        }
        $request->user()->currentAccessToken()->delete();
        return response()->json([
            'message' => 'logout successfully'
        ]);
    }
    
    public function register(RegisterUserRequest $request)
    {
        $attributes=$request->validate($request->rules());
        $attributes['password']=Hash::make($attributes['password']);
        $user = User::firstWhere('number',$attributes['number']);
        if($user!=null)
        {
            return response()->json([
                'message' => 'there is already an account with this number'
            ]);
        }
        
        $user = User::create($attributes);
        $abilites=Abilities::getAbilities($user);

        return response()->json([
            'message' => 'account created succesfully',
            [
                'token' => $user->createToken(
                    'API token',
                    $abilites,
                    now()->addMonth()
                    )->plainTextToken
            ]
        ]);
    }
}
