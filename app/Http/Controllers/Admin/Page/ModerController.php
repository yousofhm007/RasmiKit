<?php

namespace App\Http\Controllers\Admin\Page;

use App\Http\Controllers\Controller;
use App\Models\Admin\Admin;
use Illuminate\Http\Request;

class ModerController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {

        return view('Admin.page.Moder');
    }


    public function store(Request $request)
    {
        $admin = Admin::all();
        $array = [];
        foreach ($admin as $row) {
            array_push($array, [
                "id" => $row->id,
                "full_name" => $row->name,
                "role" => $row->role,
                "phone" => $row->phone,
                "email" => $row->email,
                "billing" => $row->email,
                "status" => $row->login,
            ]);
        }

        return response()->json(['data' => $array]);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(int $id)
    {

        Admin::find($id)->delete();
        return $id;

    }
}
