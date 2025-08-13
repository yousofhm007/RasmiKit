<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class RoleAdmin
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next,... $role): Response
    {
        if (!users_admin()) {
            abort(404);
        }
        if (!in_array(users_admin()->role, $role)) {
            abort(403);
        }

        return $next($request);
    }
}
