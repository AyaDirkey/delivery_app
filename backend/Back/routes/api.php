<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\UserController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ShopController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\OrderController;
use App\Http\Controllers\LocationController;

//Auth 
Route::post('/number_login', [AuthController::class, 'numberLogin']);
Route::post('/email_login', [AuthController::class, 'emailLogin']);
Route::middleware('auth:sanctum')->post('/logout', [AuthController::class, 'logout']);
Route::post('/register', [AuthController::class, 'register']);
Route::middleware('auth:sanctum')->post('/verify', [AuthController::class, 'verify']);
Route::middleware('auth:sanctum')->post('/resend', [AuthController::class, 'resendCode']);








//users 
Route::middleware('auth:sanctum')->prefix('user')->controller(UserController::class)->group(function () {
    Route::post('/update', 'update');
    Route::post('/favourites', 'favourites');
    Route::post('/favourites/add', 'addFavourite');
    Route::post('/favourites/remove', 'removeFavourite');
});


//shops
Route::prefix('shops')->controller(ShopController::class)->group(function () {
    Route::post('/', 'index');
    Route::post('/show', 'show');
    Route::middleware('auth:sanctum')->post('/store', 'store');
});


//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::post('/', 'index');
    Route::post('/show', 'show');
    Route::middleware('auth:sanctum')->post('/store', 'store');
});


//products
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::post('/', 'index');
    Route::post('/show', 'show');
    Route::middleware('auth:sanctum')->post('/store', 'store');
    Route::middleware('auth:sanctum')->post('/update', 'update');
    Route::middleware('auth:sanctum')->post('/destroy', 'destroy');
    // Route::post('/filter_search' , 'filter_search'); 
});


//orders
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    Route::post('/store', 'store');
    Route::post('/cancel', 'cancel');
    Route::post('/show', 'show');
    Route::post('/update_order_status', 'updateOrderStatus');
    Route::post('/update', 'update');
});
