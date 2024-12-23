<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Laravel\Sanctum\PersonalAccessToken;
class EmailLoginUserRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(Request $request): bool
    {
        if ($request->hasHeader('Authorization')) { 
            $token = str_replace('Bearer ', '', $request->header('Authorization')); 
            $accessToken = PersonalAccessToken::findToken($token); 
            if ($accessToken) { 
                Auth::setUser($accessToken->tokenable); 
            }
        }
        return !Auth::user();
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'email' => ['required', 'string', 'email','exists:users,email'],
            'password' => ['required', 'string', 'min:8']
        ];
    }
}
