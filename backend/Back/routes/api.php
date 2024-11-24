<?php

use App\Http\Controllers\AuthController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ShopController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\OrderController;
/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

//shops
Route::prefix('shops')->controller(ShopController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('{id}', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('{id}', 'update'); 
    Route::middleware('auth:sanctum')->delete('{id}', 'delete'); 
    Route::post('search' , 'search');
});

//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('{id}', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('{id}', 'update'); 
    Route::middleware('auth:sanctum')->delete('{id}', 'delete'); 
});


//products
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('{id}', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('{id}', 'update'); 
    Route::middleware('auth:sanctum')->delete('{id}', 'delete'); 
    Route::get('search/{name}' , 'search');
});


//orders
Route::prefix('orders')->controller(OrderController::class)->group(function () {
    Route::get('/', 'store'); 
    Route::get('{id}/status', 'updateStatus'); 
    Route::post('/{id}/payment-method', 'updatePaymentMethod'); 
    Route::put('/user/{userId}', 'getUserOrders'); 
});


Route::post('/login',[AuthController::class,'login']);
Route::middleware('auth:sanctum')->post('/logout',[AuthController::class,'logout']);
Route::post('/register',[AuthController::class,'register']);
