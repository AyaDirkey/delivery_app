<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Traits\Responses;
class APIController extends Controller
{
    use Responses;

    public function isAble($ability, $targetModel){
        return $this->authorize($ability, $targetModel);
    }
}
