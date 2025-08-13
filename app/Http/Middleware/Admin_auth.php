<?php

namespace App\Http\Middleware;

use App\Models\Admin\Admin;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class Admin_auth
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $user_id = session('user_id');
        $admin_token = session('admin_token');
        if (!$admin_token || !$user_id) {
            return redirect('/');
        }

        $user = Admin::find($user_id);
        if (!$user || $user->ip !== $admin_token) {
            session()->forget(['admin_token', 'user_id']);
            return redirect('/');
        }

        return $next($request);
    }
}
