<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Index\IndexController;
use App\Http\Controllers\Admin\IndexController as AdminIndexController;
use App\Http\Controllers\Admin\Page\ModerController;
use App\Http\Controllers\Admin\Page\SliderController as moderSliderController;


Route::controller(IndexController::class)->group(function () {
    Route::get('/', 'Welcome')->name('Welcome');
});



#admin

Route::controller(AdminIndexController::class)->prefix('Admin')->group(function () {
    #login Admin
    Route::middleware('admin_login_page')->group(function () {
        Route::get('/panel-4342342-32134545-23217387-4392-3232389-34348912-482-admin', 'login')->name('login-admin');
        Route::get('/auth/google', 'google')->name('google_admin');
        Route::get('/auth/google/callback', 'callback')->name('callback_google_admin');
    });
    #panel Admin
    Route::middleware('Admin_auth')->group(function () {
        Route::get('/Dashbord', 'Dashbord')->name('Dashbord_Admin');

        Route::resource('Moder', ModerController::class)->middleware('role:moder');
        Route::resource('Slider', moderSliderController::class)->middleware('role:moder,editir,uploder');

    });

});



