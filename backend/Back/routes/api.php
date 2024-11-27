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


//shops(search)
Route::prefix('shops')->controller(ShopController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    // Route::post('search/{name}' , 'search');
});



//Categories (done)
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
});


//products(search and update need to chexk )
Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('/show', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('/update', 'update'); 
    Route::middleware('auth:sanctum')->delete('/delete', 'delete'); 
    // Route::post('search/{name}' , 'search'); 
}); 


//orders(show and update)
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    Route::post('/','store');
    Route::get('/', 'index');
    Route::delete('/destroy', 'destroy'); 
    // Route::get('/orders/{id}', 'show');
    // Route::get('/orders', 'index');
    Route::post('/update-status', 'updateStatus');    
});


//Auth (done)
Route::post('/login',[AuthController::class,'login']);
Route::middleware('auth:sanctum')->post('/logout',[AuthController::class,'logout']);
Route::post('/register',[AuthController::class,'register']);


//users (done)
Route::middleware('auth:sanctum')->prefix('user')->controller(UserController::class)->group(function(){
    Route::post('/update','update');
    Route::get('/favourites','favourites');
    Route::post('/favourites/add','addFavourite');
    Route::post('/favourites/remove','removeFavourite');
    Route::post('/user/profile-picture', 'updateProfilePicture');
});

