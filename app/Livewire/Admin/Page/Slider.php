<?php

namespace App\Livewire\Admin\Page;

use App\Models\Index\Slider as IndexSlider;
use Illuminate\Support\Str;
use Livewire\Component;
use Illuminate\Support\Facades\Validator;
use Livewire\WithFileUploads;
class Slider extends Component
{
    use WithFileUploads;

    public $id, $image, $title, $text, $text_link, $link, $show;


    function update_val(int $id)
    {

        $post = IndexSlider::find($id);
        $this->id = $post->id;
        $this->image = $post->image;
        $this->title = $post->title;
        $this->text = $post->text;
        $this->text_link = $post->link_text;
        $this->link = $post->link;
        $this->show = $post->show;
    }



    function edit(int $id)
    {
        $validator = Validator::make(
            [
                'title' => $this->title,
                'image' => $this->image,
                'text' => $this->text,
                'text_link' => $this->text_link,
                'link' => $this->link,
            ],
            [
                'title' => 'required',
                'image' => 'mimes:webp|max:5000',
                'text' => 'required',
                'text_link' => 'required',
                'link' => 'required',
            ]
        );

        if ($validator->fails()) {
            toastr()->error($validator->errors()->first(), ['closeButton' => true], 'خطا');
            return;
        }


        $filename = Str::uuid() . '.' . $this->image->getClientOriginalName();
        $this->image->storeAs('uploads/Slider', $filename, 'public');
        unlink(storage_path('app/private/livewire-tmp/' . $this->image->getFilename()));

dd($filename);
        // $data = [
        //     'title' => $this->title,
        //     'image' => $this->email,
        //     'role' => $this->role,
        //     'phone' => $this->phone,
        // ];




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
        return view('livewire.admin.page.slider');
    }
}
