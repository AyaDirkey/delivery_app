<?php

namespace App\Services;
use App\Models\Image;
class ImagesService
{
    public const ATTRIBUTES=[
        'path' => null,
        'product_id' => null,
        'category_id' => null,
        'shop_id' => null,
        'user_id' => null,
    ];

    public function addImages($images,$key,$value){
        if(is_null($images)){
            return;
        }
        foreach($images as $image){
            $attributes=self::ATTRIBUTES;
            $attributes['path']=$image;
            $attributes[$key]=$value;
            Image::create($attributes);
        }
        return;
    }
    
    public function removeImages($key, $value){
        while(true){
            $image=Image::firstWhere($key,'=',$value);
            if(is_null($image))break;
            $image->delete();
        }
        return;
    }

    public function getImages($key,$value){
        $images=Image::where($key,'=',$value);
        return $images;
    }
    
}