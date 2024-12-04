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
use Illuminate\Foundation\Auth\EmailVerificationRequest;

class AuthController extends Controller
{
    public function login(LoginUserRequest $request)
    {
        $attributes=$request->validate($request->rules());

        if(!Auth::attempt($attributes))
        {
            return response()->json([
                'message' => 'Invalid credentials'
            ]);
        }

        $user = User::firstWhere('number',$attributes['number']);
        $abilities=Abilities::getAbilities($user);
        return response()->json([
            'message' => 'login succesfully',
            'data' => [
                'token' => $user->createToken
                ('API token',
                $abilities,
                now()->addMonth()
                )->plainTextToken
            ]
        ]);
    }

    
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();
        return response()->json([
            'message' => 'logout successfully'
        ]);
    }




    public function register(RegisterUserRequest $request) {
        $attributes = $request->validate($request->rules());
        $attributes['password'] = Hash::make($attributes['password']);
        $user = User::firstWhere('number', $attributes['number']);
        if ($user != null) {
            return response()->json([
                'message' => 'there is already an account with this number'
            ], 409);
        }
        $user = User::create($attributes);


        $user->sendEmailVerificationNotification();


        $abilities = Abilities::getAbilities($user);
        return response()->json([
            'message' => 'account created successfully',
            'data' => [
                'token' => $user->createToken(
                    'API token',
                    $abilities,
                    now()->addMonth()
                )->plainTextToken
            ]
        ]);
    }





    public function verifyEmail(EmailVerificationRequest $request) { 
        $request->fulfill();
         return response()->json(['message' => 'Email verified successfully.']); 
        }
    
    
    
    public function resendVerificationEmail(Request $request) { 

        $request->user()->sendEmailVerificationNotification(); 

        return response()->json(['message' => 'Verification link sent!']);

     }




}
