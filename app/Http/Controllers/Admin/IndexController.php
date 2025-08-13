<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Admin\Admin;
use Illuminate\Http\Request;
use Laravel\Socialite\Facades\Socialite;
use Illuminate\Support\Str;
use Illuminate\Support\Facades\Hash;

class IndexController extends Controller
{
    public function login()
    {

        return view('Admin.loginAdmin.login');

    }

    public function google()
    {
        return Socialite::driver('google')->redirect();
    }

    public function callback()
    {

        try {
            $googleUser = Socialite::driver('google')->user();


            $user = Admin::where('email', $googleUser->email)->first();
            if ($user) {
                $token = md5(time() . time() . time() . $user->id . time() . time() . time() . microtime());
                $user->ip = $token;
                $user->login = 'google';
                $user->save();
                session(['user_id' => $user->id, 'admin_token' => $token]);
                return redirect('Admin/Dashbord');
            }

            return redirect('/');

        } catch (\Exception $e) {
            toastr()->error('ورود با گوگل با خطا مواجه شد ', ['closeButton' => true], 'خطا');
            return redirect('Admin/panel-4342342-32134545-23217387-4392-3232389-34348912-482-admin');
            ;

        }

    }

    public function Dashbord()
    {

        return view('Admin.page.Dashbord');

    }



}
