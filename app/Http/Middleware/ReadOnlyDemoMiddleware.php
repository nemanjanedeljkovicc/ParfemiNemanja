<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ReadOnlyDemoMiddleware
{
    public function handle(Request $request, Closure $next): Response
    {
        if (filter_var(config('app.demo_read_only'), FILTER_VALIDATE_BOOLEAN)
            && ! $request->isMethodSafe()) {
            abort(403, 'This public demo is read-only.');
        }

        return $next($request);
    }
}
