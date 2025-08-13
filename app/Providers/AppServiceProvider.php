<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;
use Illuminate\Foundation\AliasLoader;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\Http;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        AliasLoader::getInstance([
            'jdate' => \Morilog\Jalali\CalendarUtils::class,
            'Jalali' => \Morilog\Jalali\Jalalian::class,
            'SEO' => \Artesaos\SEOTools\Facades\SEOTools::class,
        ]);

    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
         Validator::extend('recaptcha', function ($at, $value, $params, $validator) {
            $response = Http::asForm()->post('https://www.google.com/recaptcha/api/siteverify', [
                'secret' => config('services.recaptcha.secret_key'),
                'response' => $value,
                'remoteip' => request()->ip(),
            ]);
            $result = json_decode($response->getBody());
            return $result->success;
        });
    }
}
