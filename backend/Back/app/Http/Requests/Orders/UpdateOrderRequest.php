<?php

namespace App\Http\Requests\Orders;

use App\Permissions\Abilities;
use Illuminate\Foundation\Http\FormRequest;
use App\Models\Order;
class UpdateOrderRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        $order=Order::firstWhere('id','=',$this->id);
        if($order->status != 'Pending')return false;
        if($order->user_id != $this->user()->id)return false;
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'id' => ['required', 'exists:orders,id'],
            'products' => ['required', 'array'],
            'products.*.id' => ['required', 'exists:products,id'],
            'products.*.quantity' => ['required', 'integer', 'min:1'],
            'location' => ['required', 'array'],
            'location.*.longitude' => ['required', 'numeric'],
            'location.*.langitude' => ['required', 'numeric'],
            'location.*.city' => ['required', 'string'],
            'location.*.street' => ['required', 'string'],
        ];
    }
}
