<?php

namespace App\Http\Controllers\Admin\Page;

use App\Http\Controllers\Controller;
use App\Models\Index\Slider;
use Illuminate\Http\Request;

class SliderController extends Controller
{


    public function index()
    {

        return view('Admin.page.Slider');
    }


    public function store(Request $request)
    {
        $admin = Slider::all();
        $array = [];
        foreach ($admin as $row) {
            array_push($array, [
                "id" => $row->id,
                "title" => $row->title,
                "image" => $row->image,
                "show" => $row->show,
            ]);
        }

        return response()->json(['data' => $array]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(int $id)
    {

        Slider::find($id)->delete();
        return $id;

    }

}
