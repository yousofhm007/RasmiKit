<?php

namespace App\Http\Controllers\Index;

use App\Http\Controllers\Controller;
use App\Models\Index\Baner;
use App\Models\Index\Slider;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use SEO;

class IndexController extends Controller
{

    public function __construct()
    {
        Cache::flush();

    }

    public function Welcome()
    {




        $slider = Cache::remember('slider', 259200, function () {
            return Slider::whereShow('1')->orderByDesc('updated_at')->get();
        });

        $baner_up = Cache::remember('baner_up', 259200, function () {
            return Baner::whereShow('1')->whereType('up')->orderByDesc('updated_at')->limit(3)->get();
        });

        $baner_down = Cache::remember('baner_down', 259200, function () {
            return Baner::whereShow('1')->whereType('down')->orderByDesc('updated_at')->limit(2)->get();
        });




        $data = [
            'slider' => $slider,
            'baner_up' => $baner_up,
            'baner_down' => $baner_down,

        ];
        return view('welcome', ['data' => $data]);


    }

}
