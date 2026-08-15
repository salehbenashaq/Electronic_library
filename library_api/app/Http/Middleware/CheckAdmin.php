<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;


class CheckAdmin
{
    public function handle(Request $request, Closure $next)
    {
        $user = $request->user();

        if (!$user || $user->role !== 'admin') {
            return response()->json(['message' => 'ليس لديك صلاحية الوصول.'], 403);
        }

        return $next($request);
    }
}
