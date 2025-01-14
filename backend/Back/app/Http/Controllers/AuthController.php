<?php

namespace App\Http\Controllers;

use App\Http\Requests\Auth\EmailLoginUserRequest;
use App\Http\Requests\Auth\RegisterUserRequest;
use App\Http\Requests\Auth\NumberLoginUserRequest;
use App\Http\Requests\Auth\ResendCodeRequest;
use App\Http\Requests\Auth\ResetPasswordRequest;
use App\Http\Requests\Auth\VerifyAccountRequest;
use App\Http\Requests\Auth\ResetPasswordCodeRequest;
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
            return $this->error(__("Invalid credentials"), 0);
        }

        $user = User::with(['images', 'location'])
            ->firstWhere('number', $attributes['number']);
        $user->fcm_token = $request->fcm_token;
        $user->save();
        $abilities = Abilities::getAbilities($user->type);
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
    public function emailLogin(EmailLoginUserRequest $request)
    {
        $attributes = $request->validate($request->rules());

        if (!Auth::attempt($attributes)) {
            return $this->error(__("Invalid credentials"), 0);
        }

        $user = User::with(['images', 'location'])
            ->firstWhere('email', $attributes['email']);
        $user->fcm_token = $request->fcm_token;
        $user->save();
        $abilities = Abilities::getAbilities($user->type);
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
        $user = User::find($request->user()->id);
        $user->fcm_token = null;
        $user->save();
        //Auth::logout();
        return $this->message(__("logout succesfully"));
    }
    public function register(RegisterUserRequest $request)
    {
        $attributes = $request->validate($request->rules());
        $attributes['password'] = Hash::make($attributes['password']);
        $otp = Rand(10000, 99999);
        $attributes['otp'] = $otp;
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
    public function resendCode(ResendCodeRequest $request)
    {
        $otp = Rand(10000, 99999);
        $user = User::firstWhere('id', $request->user()->id);
        $user->otp = $otp;
        $user->save();
        $user->notify(new EmailVerificationNotification('code: ' . $otp));
        return $this->message(__('a new verification code is sent'));
    }
    public function verify(VerifyAccountRequest $request)
    {
        // Verify OTP 
        if ($request->otp == $request->user()->otp) {
            // OTP is valid 
            $user = User::firstWhere('id', $request->user()->id);
            $user->email_verified_at = now();
            $user->otp = null;
            $user->save();
            return $this->ok(
                __('account verified successfully'),
                $user
            );
        } else {
            // OTP is invalid 
            return $this->message(
                __('Invalid OTP'),
                0
            );
        }
    }
    public function resetPasswordCode(ResetPasswordCodeRequest $request)
    {
        $otp = Rand(10000, 99999);
        $user = User::firstWhere('email', $request->email);
        $user->password_otp = $otp;
        $user->save();
        $user->notify(new EmailVerificationNotification('code: ' . $otp));
        return $this->message(__('a verification code is sent'));
    }
    public function resetPassword(ResetPasswordRequest $request)
    {
        $user = User::firstWhere('email', $request->email);
        if ($user->password_otp != $request->otp) {
            return $this->error(
                __('invalid OTP'),
                0
            );
        }
        $user->password_otp = null;
        $user->password = Hash::make($request->password);
        $user->save();
        return $this->message(__('password updated successfully'));
    }
}
