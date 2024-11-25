<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\User;
use App\Models\Product;
use App\Models\Location;

class Order extends Model
{
    use HasFactory;

    protected $fillable = [
        'user_id',
        'status',
        'total_price',
        'product_id',
        'location_id'
    ];

    public function user(){
        return $this->belongsTo(User::class , 'user_id');
    }


    public function product(){
        return $this->belongsTo(Product::class , 'user_id');
    }

    public function location(){
        return $this->belongsTo(Location::class , 'user_id');
    }

}