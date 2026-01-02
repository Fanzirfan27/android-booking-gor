<?php

namespace App\Http\Controllers;

use Illuminate\Support\Facades\Auth;

class DashboardViewController extends Controller
{
    public function redirect()
    {
        if (Auth::check()) {
            if (Auth::user()->role === 'admin') {
                return redirect()->route('admin.dashboard');
            } else {
                return redirect()->route('user.dashboard');
            }
        }

        return redirect()->route('login');
    }

    public function admin()
    {
        return view('dashboard.admin', [
            'user' => Auth::user()
        ]);
    }

    public function user()
    {
        return view('dashboard.user', [
            'user' => Auth::user()
        ]);
    }
}

