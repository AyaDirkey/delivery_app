<?php

namespace App\Http\Controllers;

use App\Http\Requests\Auth\EmailLoginUserRequest;
use App\Http\Requests\Auth\RegisterUserRequest;
use App\Http\Requests\Auth\NumberLoginUserRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Permissions\Abilities;
use App\Notifications\EmailVerificationNotification;

class AuthController extends APIController
{
    public function numberLogin(NumberLoginUserRequest $request)
    {
        $attributes = $request->validate($request->rules());

        if (!Auth::attempt($attributes)) {
            return $this->error(__("Invalid credentials"), 401);
        }

        $user = User::firstWhere('number', $attributes['number']);
        $abilities = Abilities::getAbilities($user);
        return $this->ok(
            __("login succesfully"),
            [
                'token' => $user->createToken
                (
                    'user token for ' . $user->first_name,
                    $abilities,
                    now()->addMonth()
                )->plainTextToken,
                'user' => $user
            ]
        );
    }

    public function emailLogin(EmailLoginUserRequest $request){
        $attributes = $request->validate($request->rules());

        if (!Auth::attempt($attributes)) {
            return $this->error(__("Invalid credentials"), 401);
        }

        $user = User::firstWhere('email', $attributes['email']);
        $abilities = Abilities::getAbilities($user);
        return $this->ok(
            __("login succesfully"),
            [
                'token' => $user->createToken
                (
                    'user token for ' . $user->first_name,
                    $abilities,
                    now()->addMonth()
                )->plainTextToken,
                'user' => $user
            ]
        );
    }

    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();
        Auth::logout();
        return $this->message(__("logout succesfully"));
    }



    public function register(RegisterUserRequest $request)
    {
        $attributes = $request->validate($request->rules());
        $attributes['password'] = Hash::make($attributes['password']);
        $user = User::firstWhere('number', $attributes['number']);
        if ($user != null) {
            return response()->json([
                'message' => __("there is already an account with this number"),
            ], 409);
        }
        $otp=Rand(10000,99999);
        $attributes['otp']=$otp;
        $user = User::create($attributes);
        
        $user->notify(new EmailVerificationNotification($otp));
        $abilities = Abilities::getAbilities($user);
        return $this->ok(
            __("account created successfully"),
            [
                'token' => $user->createToken(
                    'user token for ' . $user->first_name,
                    $abilities,
                    now()->addMonth()
                )->plainTextToken,
                'user' => $user
            ]
        );
    }

    public function resendCode(Request $request){
        if($request->user()->email_verified_at!=null){
            return $this->message('account already verified');
        }
        $otp=Rand(10000,99999);
        $user=User::firstWhere('id',$request->user()->id);
        $user->otp=$otp;
        $user->save();
        $user->notify(new EmailVerificationNotification($otp));
        return $this->message('verification code sent again');
    }

    public function verify(Request $request){
        // Verify OTP 
        if ($request->otp == $request->user()->otp) { 
            // OTP is valid 
            $user=User::firstWhere('id',$request->user()->id);
            $user->email_verified_at=now();
            $user->save();
            return $this->ok(
                'OTP verified successfully',
                $user
            );
        } 
        else { 
            // OTP is invalid 
            return $this->message(
                'Invalid OTP'
            );
        }
    }
}
