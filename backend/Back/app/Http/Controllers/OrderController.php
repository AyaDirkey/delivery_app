<?php
namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\Order;
use App\Models\Product;
use App\Models\BreakTable;
use App\Models\User;
use Illuminate\Support\Facades\Validator;

class OrderController extends Controller
{
    public function add_order(Request $request)
    {
        $validator = Validator::make($request->all(), [
            'product_id' => 'required|exists:products,id', 
            'quantity' => 'required|integer|min:1', 
            'location_id' => 'nullable|exists:locations,id',
        ]);
        if ($validator->fails()) {
            return response()->json([
                'success' => false,
                'message' => 'Validation failed',
                'errors' => $validator->errors(),
            ], 422);
        }
        try {
            $user_id = Auth::id(); 
            if (!$user_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $product = Product::find($request->product_id);
            if (!$product) {
                return response()->json([
                    'success' => false,
                    'message' => 'Product not found',
                ], 404);
            }
            $quantityRequested = $request->quantity;
            if ($product->quantity < $quantityRequested) {
                return response()->json([
                    'success' => false,
                    'message' => 'Not enough stock available for the requested quantity',
                ], 400);
            }
            $product->quantity -= $quantityRequested;
            $product->save();
            $order = new Order;
            $order->user_id = $user_id;
            $order->product_id = $request->product_id;
            $order->quantity = $quantityRequested; 
            $order->save();
            return response()->json([
                'success' => true,
                'message' => 'Order created successfully',
                'data' => $order, 
            ], 201);
    
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while creating the order',
                'error' => $e->getMessage(),
            ], 500);
        }
    }
    
    
    public function myOrder(){
        try {
            $user_id = Auth::id();
            if (!$user_id) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $orders = Order::where('user_id', $user_id)->get();
                if ($orders->isEmpty()) {
                return response()->json([
                    'success' => true,
                    'message' => 'No orders found',
                    'data' => [],
                ], 200);
            }
            $totalPrice = $orders->sum(function ($order) {
                return $order->product->price; 
            });
            return response()->json([
                'success' => true,
                'message' => 'Orders retrieved successfully',
                'data' => $orders,
                'total_price' => $totalPrice,
            ], 200);
    
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while retrieving orders',
                'error' => $e->getMessage(),
            ], 500);
        }
    }

    
    public function confirmOrder(Request $request) {
        try {
            $userid = Auth::id();
            if (!$userid) {
                return response()->json([
                    'success' => false,
                    'message' => 'User not authenticated',
                ], 401);
            }
            $orders = Order::where('user_id', $userid)->get();
            if ($orders->isEmpty()) {
                return response()->json([
                    'success' => false,
                    'message' => 'No orders in cart',
                ], 400);
            }
            $user = Auth::user();
            $name = $user->name;
            $phone = $user->phone;
                $location_id = $request->location_id ?? $user->location_id;
                if ($request->has('change_address') && $request->change_address == true) {
                $area = $request->area;
                $street = $request->street;
                if (!$area || !$street) {
                    return response()->json([
                        'success' => false,
                        'message' => 'Area and street are required if changing the address.',
                    ], 400);
                }
            }
            $orderDetails = [];
            foreach ($orders as $item) {
                $newOrder = new Order;
                $newOrder->user_id = $userid;
                $newOrder->product_id = $item->product_id;
                $newOrder->location_id = $location_id;
                $newOrder->quantity = $item->quantity;
                $newOrder->status = 'Pending';
                $newOrder->save();
                $orderDetails[] = [
                    'product_name' => $item->product->name,
                    'quantity' => $item->quantity,
                    'price' => $item->product->price,
                ];
            }
                Order::where('user_id', $userid)->delete();
            $totalPrice = array_reduce($orderDetails, function ($total, $order) {
                return $total + ($order['price'] * $order['quantity']);
            }, 0);
                return response()->json([
                'success' => true,
                'message' => 'Order confirmed successfully. Your cart is now empty.',
                'data' => [
                    'name' => $name,
                    'phone' => $phone,
                    'location_id' => $location_id,
                    'orders' => $orderDetails,
                    'total_price' => $totalPrice,
                ],
            ], 200);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => 'An error occurred while confirming the order',
                'error' => $e->getMessage(),
            ], 500);
        }
    }
    
    
    public function Update_Order_Status(Request $request, $id) {
        $validated = $request->validate([
            'status' => 'required|in:canceled,delivering,delivered',
        ]);
        $order = Order::findOrFail($id);
        if (!$order) {
            return response()->json([
                'success' => false,
                'message' => 'Order not found',
            ], 404);
        }
        $order->status = $request->status;
        $order->save();
        return response()->json([
            'success' => true,
            'message' => 'Order status updated successfully',
            'data' => $order,
        ], 200);
    }


    public function Get_All_User_Orders($id) {
            $orders = Order::where('user_id', $id)->get();
            if ($orders->isEmpty()) {
                return response()->json([
                    'success' => true,
                    'message' => 'No orders found for this user',
                    'data' => [],
                ], 200);
            }
            return response()->json([
                'success' => true,
                'message' => 'Orders retrieved successfully',
                'data' => $orders,
            ], 200);
    }
}
