<?php

namespace App\Http\Controllers;

use App\Services\ImagesService;
use Illuminate\Support\Facades\Auth;
use Laravel\Sanctum\PersonalAccessToken;
use App\Traits\Responses;
use App\Traits\Images;
class APIController extends Controller
{
    use Responses;
    use Images;
    /*protected $imagesService;

    public function __construct(ImagesService $imagesService){
        $this->$imagesService=$imagesService;
    }*/

    public function isAble($ability, $targetModel){
        return $this->authorize($ability, $targetModel);
    }

    public function checkUserID($request){
        if ($request->hasHeader('Authorization')) {
            $token = str_replace('Bearer ', '', $request->header('Authorization'));
            $accessToken = PersonalAccessToken::findToken($token);
            if ($accessToken) {
                Auth::setUser($accessToken->tokenable);
            }
        }
        if (!Auth::user())
            $user_id = 0;
        else
            $user_id = Auth::user()->id;
        return $user_id;
    }
}
