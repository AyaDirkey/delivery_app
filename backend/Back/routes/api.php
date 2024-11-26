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
    Route::post('search/{name}' , 'search');
});

//Categories
Route::prefix('categories')->controller(CategoryController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('{id}', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('{id}', 'update'); 
    Route::middleware('auth:sanctum')->delete('{id}', 'delete'); 
});


Route::prefix('products')->controller(ProductController::class)->group(function () {
    Route::get('/', 'index'); 
    Route::get('{id}', 'show'); 
    Route::middleware('auth:sanctum')->post('/', 'store'); 
    Route::middleware('auth:sanctum')->put('{id}', 'update'); 
    Route::middleware('auth:sanctum')->delete('{id}', 'delete'); 
    Route::post('search/{name}' , 'search');
}); 


//orders
Route::middleware('auth:sanctum')->prefix('orders')->controller(OrderController::class)->group(function () {
    ////////////////////////////// Aya's Routes  //////////////////////////////////
    Route::post('/', 'add_order');
    Route::get('/my_orders', 'myOrder');
    Route::post('/confirm','confirmOrder');
    Route::put('/{id}', 'Update_Order_Status');
    Route::get('users/{id}', 'Get_All_User_Orders');
    ////////////////////////////// Salim's Routes  //////////////////////////////////
    Route::post('/','store');
});


//location
Route::middleware('auth:sanctum')->prefix('locations')->controller(LocationController::class)->group(function () {
    Route::post('/', 'store');
    Route::put('/{id}', 'update');
});


Route::post('/login',[AuthController::class,'login']);
Route::middleware('auth:sanctum')->post('/logout',[AuthController::class,'logout']);
Route::post('/register',[AuthController::class,'register']);

Route::middleware('auth:sanctum')->prefix('user')->controller(UserController::class)->group(function(){
    Route::post('/update','update');
    Route::get('/favourites','favourites');
    Route::post('/favourites/add','addFavourite');
    Route::post('/favourites/remove','removeFavourite');
});

