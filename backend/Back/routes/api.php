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
Route::post('/login',[AuthController::class,'login']);
Route::middleware('auth:sanctum')->post('/logout',[AuthController::class,'logout']);
Route::post('/register',[AuthController::class,'register']);


//users 
Route::middleware('auth:sanctum')->prefix('user')->controller(UserController::class)->group(function(){
    Route::post('/update_profile','update_profile');
    Route::get('/favourites','favourites');
    Route::post('/favourites/add','add_favourite');
    Route::post('/favourites/remove','remove_favourite');
});


//shops
Route::prefix('shops')->controller(ShopController::class)->group(function () {
    Route::get('/', 'shops'); 
    Route::get('/show_shop', 'show_shop'); 
    Route::middleware('auth:sanctum')->post('/', 'add_shop'); 
});


//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', 'categories'); 
    Route::get('/show_category', 'show_category'); 
    Route::middleware('auth:sanctum')->post('/', 'add_category'); 
});


//products
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'products'); 
    Route::get('/show_product', 'show_product'); 
    Route::middleware('auth:sanctum')->post('/', 'add_product'); 
    Route::middleware('auth:sanctum')->put('/update_product', 'update_product'); 
    Route::middleware('auth:sanctum')->delete('/remove_product', 'remove_product'); 
    // Route::get('/filter_search' , 'filter_search'); 
}); 


//orders
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    Route::post('/','add_order');
    Route::delete('/remove_order', 'remove_order'); 
    Route::get('/show_order', 'show_order');
    Route::post('/update_order_status', 'update_order_status');    
});




