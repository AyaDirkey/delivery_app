<?php

namespace App\Permissions;
use App\Models\User;

final class Abilities{
    public const ADMIN='admin';
    public const USER='user';

    public static function getAbilities(User $user)
    {
        if($user->is_admin){
            return [self::ADMIN];
        }
        else return [self::USER];
    }
   
}