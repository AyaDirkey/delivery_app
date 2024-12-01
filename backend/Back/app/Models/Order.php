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
        'status',
        'total_price',
        'location_id', 
        'total_delivery_cost',
         'user_id',
    ];

    protected $hidden = [
        'created_at',
        'updated_at',
        'id' ,
        'location_id',
      
    ];

    public function user(){
        return $this->belongsTo(User::class , 'user_id');
    }

    public function location(){
        return $this->belongsTo(Location::class , 'location_id');
    }

}
