<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use App\Models\User;


class Location extends Model
{
    use HasFactory;
    
    protected $fillable = [
        'longitude',
        'langitude',
        'city',
        'street',
    ];

    public function users(){
        return $this->hasMany(User::class,'location_id');
    }
    
    public function orders(){
        return $this->hasMany(Order::class,'location_id');
    }
}
