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
        $location = Location::firstOrCreate(
            ['longitude', 'latitude', 'city', 'street'],
            $attributes
        );
        return $location->id;
    }
}