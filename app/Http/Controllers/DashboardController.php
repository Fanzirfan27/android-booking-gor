<?php

namespace App\Http\Controllers;

use App\Models\Booking;
use Illuminate\Http\Request;

class DashboardController extends Controller
{

public function stats(Request $request)
{
    $today = now()->format('Y-m-d');

    $userCount = \App\Models\User::count();
    $activeBookingCount = \App\Models\Booking::whereDate('tanggal', $today)->count();
    $fieldCount = \App\Models\Lapangan::count();

    $bookingsToday = \App\Models\Booking::with('lapangan')
        ->whereDate('tanggal', $today)
        ->get()
        ->map(function ($booking) {
            return [
                'jam' => $booking->jam,
                'status' => $booking->status,
                'nama_lapangan' => $booking->lapangan->nama ?? '-',
            ];
        });

    return response()->json([
        'user_count' => $userCount,
        'active_booking_count' => $activeBookingCount,
        'field_count' => $fieldCount,
        'today_bookings' => $bookingsToday
    ]);
}

}
