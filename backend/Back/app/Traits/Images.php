<?php

namespace App\Traits;
use App\Models\Image;
use PHPUnit\Framework\Attributes\UsesFunction;
trait Images{

    protected function addImages($images,$key,$value){
        if(is_null($images)){
            return;
        }
        foreach($images as $image){
            $attributes=[
                'path' => null,
                'product_id' => null,
                'category_id' => null,
                'shop_id' => null,
                'user_id' => null,
            ];
            $attributes['path']=$image;
            $attributes[$key]=$value;
            Image::create($attributes);
        }
        return;
    }
    
    protected function removeImages($key, $value){
        while(true){
            $image=Image::firstWhere($key,'=',$value);
            if(is_null($image))break;
            $image->delete();
        }
        return;
    }

    protected function getImages($key,$value){
        $images=Image::where($key,'=',$value);
        return $images;
    }
}