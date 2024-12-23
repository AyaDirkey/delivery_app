<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;
class EmailLoginUserRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return !auth()->check();
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'email' => ['required', 'string', 'email','exists:user,email'],
            'password' => ['required', 'string', 'min:8']
        ];
    }
}
