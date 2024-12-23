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
Route::middleware('auth:sanctum')->post('/verify',[AuthController::class, 'verify']);








//users 
Route::middleware('auth:sanctum')->prefix('user')->controller(UserController::class)->group(function(){
    Route::post('/update','update');
    Route::get('/favourites','favourites');
    Route::post('/favourites/add','addFavourite');
    Route::post('/favourites/remove','removeFavourite');
    Route::post('/change','change');
});


//shops
Route::prefix('shops')->controller(ShopController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware(['auth:sanctum', 'token.ability:ADMIN'])->post('/', 'store'); 
});


//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', action: 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware(['auth:sanctum', 'token.ability:ADMIN'])->post('/', 'store'); 
});


//products
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware(['auth:sanctum','token.abilities:ADMIN'])->post('/', 'store'); 
    Route::middleware(['auth:sanctum','token.abilities:ADMIN'])->put('/update', 'update'); 
    Route::middleware(['auth:sanctum','token.abilities:ADMIN'])->delete('/destroy', 'destroy'); 
    // Route::get('/filter_search' , 'filter_search'); 
}); 


//orders
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    Route::post('/','store');
    Route::delete('/remove', 'destroy'); 
    Route::get('/show', 'show');
    Route::middleware('token.ability:ADMIN')->post('/update_order_status', 'updateOrderStatus');   
    Route::put('/update', 'update'); 
});
