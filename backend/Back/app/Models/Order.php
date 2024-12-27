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
        'user_id',
        'pay_method'
    ];

    protected $hidden = [
        'created_at',
        'updated_at',
        'id',
        'location_id',
    ];

    public function user()
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function location()
    {
        return $this->belongsTo(Location::class, 'location_id');
    }

    public function products()
    {
        return $this->belongsToMany(Product::class, 'break_tables', 'order_id', 'product_id');
    }

    public function relations()
    {
        return $this->hasMany(BreakTable::class, 'order_id');
    }
}
