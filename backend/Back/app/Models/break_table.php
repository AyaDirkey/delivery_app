<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\User;
use App\Models\Product;
use App\Models\Shop;
use App\Models\Category;
use App\Models\Order;
use App\Models\Location;

class break_table extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'product_id',
        'shop_id',
        'category_id',
        'order_id',
        'quantity',
        'location_id'
    ];

    public function user(){
        return $this->belongsTo(User::class , 'user_id');
    }

    public function product(){
        return $this->belongsTo(Product::class , 'product_id');
    }

    public function category(){
        return $this->belongsTo(Category::class , 'category_id');
    }

    public function shop(){
        return $this->belongsTo(Shop::class , 'shop_id');
    }

    public function order(){
        return $this->belongsTo(Order::class , 'order_id');
    }

    public function location(){
        return $this->belongsTo(Location::class , 'location_id');
    }
}