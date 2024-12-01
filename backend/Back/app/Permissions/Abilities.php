<?php

namespace App\Permissions;
use App\Models\User;

final class Abilities{
    public const Admin='admin';
    public const User='user';

    public static function getAbilities(User $user)
    {
        if($user->is_admin){
            return [self::Admin];
        }
        else return [self::User];
    }
   
}