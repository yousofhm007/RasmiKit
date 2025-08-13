<?php

namespace App\Livewire\Admin\Page;

use App\Models\Admin\Admin as AdminAdmin;
use Livewire\Component;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Hash;

class Admin extends Component
{

    public $phone, $name, $pass, $email, $role, $id;


    function update_val(int $id)
    {

        $post = AdminAdmin::find($id);
        $this->id = $post->id;
        $this->role = $post->role;
        $this->email = $post->email;
        $this->name = $post->name;
        $this->phone = $post->phone;
    }

    function edit_moder(int $id)
    {
        $validator = Validator::make(
            [
                'name' => $this->name,
                'email' => $this->email,
                'password' => $this->pass,
                'role' => $this->role,
                'phone' => $this->phone,
            ],
            [
                'name' => 'required|min:6|max:18',
                'email' => 'required|email:rfc,dns',
                'password' => 'nullable|min:16',
                'phone' => 'required|digits:11',
            ]
        );

        if ($validator->fails()) {
            toastr()->error($validator->errors()->first(), ['closeButton' => true], 'خطا');
            return;
        }


        $data = [
            'name' => $this->name,
            'email' => $this->email,
            'role' => $this->role,
            'phone' => $this->phone,
        ];

        if (!empty($this->pass)) {
            $data['password'] = Hash::make($this->pass);
        }


        AdminAdmin::find($id)->update($data);

        return 7;

    }


    function creat()
    {
        $validator = Validator::make(
            [
                'name' => $this->name,
                'email' => $this->email,
                'password' => $this->pass,
                'role' => $this->role,
                'phone' => $this->phone,
            ],
            [
                'name' => 'required|min:6|max:18',
                'email' => 'required|email:rfc,dns|unique:admins',
                'password' => 'required|min:16',
                'phone' => 'required|digits:11',
            ]
        );

        if ($validator->fails()) {
            toastr()->error($validator->errors()->first(), ['closeButton' => true], 'خطا');
            return;
        }


        $data = [
            'name' => $this->name,
            'email' => $this->email,
            'role' => $this->role,
            'phone' => $this->phone,
            'password' => Hash::make($this->pass),
            'login' => 'panel',
            'ip' => md5(time() . time() . time() . time() . time() . time() . time()),
        ];

        AdminAdmin::create($data);


        $this->id = null;
        $this->role = null;
        $this->email = null;
        $this->name = null;
        $this->phone = null;

        return 7;
    }

    function res()
    {
        $this->id = null;
        $this->role = null;
        $this->email = null;
        $this->name = null;
        $this->phone = null;
    }


    public function render()
    {
        return view('livewire.admin.page.admin');
    }
}
