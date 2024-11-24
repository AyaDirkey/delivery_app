<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Order;
class OrderController extends Controller
{
    public function store(Request $request) {
        $validated = $request->validate([
            'status' => 'required|in:canceled,delivering,delivered',
            'location' => 'required|string',
            'total_price' => 'required|numeric',
            'pay_method' => 'required|in:cash,credit card',
            'user_id' => 'required|exists:users,id',
        ]);
        $order = new Order();
        $order->user_id = Auth::id();
        $order->location=$request->location;
        $order->total_price=$request->total_price;
        $order->pay_method=$request->pay_method;
        $order->status =$request->status;
        return response()->json([
            'message' => 'Order created successfully',
            'order' => $order
        ], 201);
    }

    public function updateStatus(Request $request, $id){
        $validated = $request->validate([
            'status' => 'required|in:canceled,delivering,delivered',
        ]);
        $order = Order::findOrFail($id);
        $order->status = $validated['status'];
        $order->save();
        return response()->json([
            'message' => 'Order status updated successfully',
            'order' => $order
        ]);
    }

    public function updatePaymentMethod(Request $request, $id){
        $validated = $request->validate([
            'pay_method' => 'required|in:cash,credit card',
        ]);
        $order = Order::findOrFail($id);
        $order->pay_method = $validated['pay_method'];
        $order->save();
        return response()->json([
            'message' => 'Payment method updated successfully',
            'order' => $order
        ]);
    }

    public function getUserOrders($id)  {
        $orders = Order::where('user_id', $id)->get();
        return response()->json([
            'orders' => $orders
        ]);
    }
}
