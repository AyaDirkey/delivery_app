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

use Illuminate\Foundation\Auth\EmailVerificationRequest;

//Auth 
Route::post('/login', [AuthController::class, 'login']);
Route::middleware('auth:sanctum')->post('/logout', [AuthController::class, 'logout']);
Route::post('/register', [AuthController::class, 'register']);

//verify email
Route::middleware('auth:sanctum')->controller(AuthController::class)->group(function(){
    Route::get('/email/verify/{id}/{hash}', 'verifyEmail')->name('verification.verify');
    Route::post('/email/verification-notification', 'resendVerificationEmail')->name('verification.send');
});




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
    Route::middleware('auth:sanctum')->post('/', 'store'); 
});


//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
});


//products
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('/update', 'update'); 
    Route::middleware('auth:sanctum')->delete('/destroy', 'destroy'); 
    // Route::get('/filter_search' , 'filter_search'); 
}); 


//orders
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    Route::post('/','store');
    Route::delete('/remove', 'destroy'); 
    Route::get('/show', 'show');
    Route::post('/update_order_status', 'updateOrderStatus');   
    Route::put('/update', 'update'); 
 
});








