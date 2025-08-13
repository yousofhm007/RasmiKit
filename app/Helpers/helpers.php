<?php

use App\Models\Admin\Admin;

if (!function_exists('cleanUserInput')) {
    function cleanUserInput($text) {
         return strip_tags($text,'<br><span></span><h1></h1><sup></sup>');
    }
}


if (!function_exists('users_admin')) {
    function users_admin() {
        $user_id = session('user_id');
        $admin_token = session('admin_token');
         $user = Admin::find($user_id);
        if ($user || $user->ip === $admin_token) {
            return $user;
        }
    }
}

