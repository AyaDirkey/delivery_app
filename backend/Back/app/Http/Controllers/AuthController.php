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
            return response()->json([
                'message' => __("Invalid credentials"),
            ], 422);
        }

        $user = User::firstWhere('number',$attributes['number']);
        $abilities=Abilities::getAbilities($user);
        return response()->json([
            'message' => __("login succesfully"),
            'data' => [
                'token' => $user->createToken
                ('API token',
                $abilities,
                now()->addMonth()
                )->plainTextToken,
                'user_id' => $user->id,
              'first_name'=>  $user->first_name,
                'last_name' => $user->last_name,
                'number' => $user->number,
              'email' =>   $user->email
            ]
        ]);
    }

    
    public function logout(Request $request)
    {
        $request->user()->currentAccessToken()->delete();
        return response()->json([
            'message' => __("logout succesfully"),
        ]);
    }



    public function register(RegisterUserRequest $request){
        $attributes = $request->validate($request->rules());
        $attributes['password'] = Hash::make($attributes['password']);
        $user = User::firstWhere('number', $attributes['number']);
        if ($user != null) {
            return response()->json([
                'message' => __("there is already an account with this number"),
            ], 409);
        }
        $user = User::create($attributes);

        $abilities = Abilities::getAbilities($user);
        return response()->json([
            'message' => __("account created successfully"),
            'data' => [
                'token' => $user->createToken(
                    'API token',
                    $abilities,
                    now()->addMonth()
                )->plainTextToken
            ]
        ]);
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
    