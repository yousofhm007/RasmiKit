<?php

use Illuminate\Foundation\Application;
use Illuminate\Foundation\Configuration\Exceptions;
use Illuminate\Foundation\Configuration\Middleware;

return Application::configure(basePath: dirname(__DIR__))
    ->withRouting(
        web: __DIR__ . '/../routes/web.php',
        commands: __DIR__ . '/../routes/console.php',
        health: '/up',
    )
    ->withMiddleware(function (Middleware $middleware) {
        $middleware->web([
            App\Http\Middleware\HtmlMifier::class,
            // App\Http\Middleware\CheckActiveSessions::class,
        ]);
        $middleware->alias([
            // 'auth_users' => App\Http\Middleware\Site\auth::class,
            // 'guest_users' => App\Http\Middleware\Site\guest::class,
            'admin_login_page' => App\Http\Middleware\Admin_login_page::class,
            'Admin_auth' => App\Http\Middleware\Admin_auth::class,
            'role' => App\Http\Middleware\RoleAdmin::class,
        ]);
    })
    ->withExceptions(function (Exceptions $exceptions) {
        //
    })->create();
