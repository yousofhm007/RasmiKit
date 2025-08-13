<?php

namespace App\Livewire\Admin\Login;

use App\Models\Admin\Admin;
use Livewire\Component;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;

class LoginAdmin extends Component
{
    public $email, $pass, $gRecaptchaResponse;
    public function login()
    {


        $validator = Validator::make(
            [
                'email' => $this->email,
                'pass' => $this->pass,
                'gRecaptchaResponse' => $this->gRecaptchaResponse,
            ],
            [
                'email' => 'required|email:rfc,dns',
                'pass' => 'required|min:8',
                'gRecaptchaResponse' => 'required|recaptcha',
            ]
        );

        if ($validator->fails()) {
            toastr()->error($validator->errors()->first(), ['closeButton' => true], 'خطا');
            return;
        }

        $user = Admin::where('email', $this->email)->first();
        if ($user && Hash::check($this->pass, $user->password)) {
            $token = md5(time() . time() . time() . $user->id . time() . time() . time() . microtime());
            $user->ip = $token;
            $user->login = 'panel';
            $user->save();
            session(['user_id' => $user->id, 'admin_token' => $token]);
            return redirect('Admin/Dashbord');
        }


        toastr()->error('اطلاعات وارد شده درست نمیباشد', ['closeButton' => true], 'خطا');



    }
    public function render()
    {
        return view('livewire.admin.login.login-admin');
    }


}
