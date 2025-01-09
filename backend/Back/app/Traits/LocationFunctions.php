<?php

namespace App\Traits;

use PHPUnit\Framework\Attributes\UsesFunction;
use App\Models\Location;
use Exception;
trait LocationFunctions
{

    protected function location($attributes)
    {
        if (is_null($attributes)) {
            return null;
        }
        $location = Location::whereAll(
            ['longitude', 'latitude', 'city', 'street'],
            $attributes
        );
        if(is_null($location)){
            $location = Location::create($attributes);
        }
        return $location->id;
    }
}