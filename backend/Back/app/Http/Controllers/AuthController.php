<?php

namespace App\Http\Controllers;

use App\Http\Requests\NumberLoginUserRequest;
use App\Http\Requests\EmailLoginUserRequest;
use App\Http\Requests\RegisterUserRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use App\Models\User;
use App\Permissions\Abilities;
use App\Notifications\EmailVerificationNotification;
use Session;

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
                    'user token',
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
                    'user token',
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
                    'user token',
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









// public function sendVerificationCode($user){
//     $toEmail = $user->email;
//     $subject = 'Simple Email Subject';
//     $body = '<p>your verification code is 123456</p>';
//     Mail::raw('your verification code is 123456', function ($message) use ($toEmail, $subject, $body) { 
//         $message->to($toEmail) 
//                 ->subject($subject) 
//                 ->setBody($body, 'text/html'); // Set content type to HTML
//     }); 
//     return response()->json(['message' => 'Email sent successfully']);
// }

// public function register(RegisterUserRequest $request) {
//     $attributes = $request->validate($request->rules());
//     $attributes['password'] = Hash::make($attributes['password']);
//     $user = User::firstWhere('number', $attributes['number']);
//     if ($user != null) {
//         return response()->json([
//             'message' => 'there is already an account with this number'
//         ], 409);
//     }
//     // $attributes['verification_code'] = Str::random(6);
//     // $attributes['verification_code_expires_at'] = Carbon::now()->addMinutes(10);
//     $user = User::create($attributes);

//     // $user->sendVerificationCode();
//     // self::sendVerificationCode($user);

//     $abilities = Abilities::getAbilities($user);
//     return response()->json([
//         'message' => 'account created successfully',
//         'data' => [
//             'token' => $user->createToken(
//                 'API token',
//                 $abilities,
//                 now()->addMonth()
//             )->plainTextToken
//         ]
//     ]);
// }

//     public function verifyCode(Request $request) {
//     $user = User::where('verification_code', $request->code)
//                 ->where('verification_code_expires_at', '>', now())
//                 ->first();

//     if (!$user) {
//         return response()->json(['message' => 'Invalid or expired verification code'], 422);
//     }

//     $user->markEmailAsVerified();
//     return response()->json(['message' => 'Email verified successfully.']);
// }




// public function resendVerificationCode(Request $request) {
//     $user = $request->user();
//     $user->verification_code = Str::random(6);
//     $user->verification_code_expires_at = Carbon::now()->addMinutes(10);
//     $user->save();

//     $user->sendVerificationCode();

//     return response()->json(['message' => 'Verification code sent!']);
// }
