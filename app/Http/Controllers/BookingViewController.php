<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Booking;
use App\Models\Lapangan;
use Illuminate\Support\Facades\Auth;

class BookingViewController extends Controller
{
    public function riwayatUser()
{
    $user = Auth::user();

    $bookings = Booking::where('user_id', $user->id)
        ->with(['user:id,username', 'lapangan:id,nama']) // relasi eager loading
        ->get();

    return view('user.riwayat_booking', compact('bookings'));
}

public function create()
{
    $lapangan = Lapangan::all();
    return view('user.form_booking', compact('lapangan'));
}

public function storeForm(Request $request)
{
    $request->validate([
        'field_id' => 'required',
        'tanggal' => 'required|date',
        'jam' => 'required'
    ]);

    $exists = Booking::where('field_id', $request->field_id)
        ->where('tanggal', $request->tanggal)
        ->where('jam', $request->jam)
        ->exists();

    if ($exists) {
        return redirect()->back()->with('error', 'Slot sudah dibooking!');
    }

    Booking::create([
        'user_id' => Auth::id(),
        'field_id' => $request->field_id,
        'tanggal' => $request->tanggal,
        'jam' => $request->jam,
        'status' => 'pending'
    ]);

    return redirect()->route('booking.form')->with('success', 'Booking berhasil!');
}

public function indexView()
    {
        $bookings = Booking::with(['user:id,username', 'lapangan:id,nama'])
            ->orderByDesc('tanggal')
            ->orderByDesc('jam')
            ->get();

        return view('bookings.index', compact('bookings'));
    }

    public function approve($id)
    {
        $booking = Booking::findOrFail($id);
        $booking->status = 'approved';
        $booking->save();

        return redirect()->route('index.bookings')->with('success', 'Booking disetujui.');
    }

    public function reject($id)
    {
        $booking = Booking::findOrFail($id);
        $booking->status = 'rejected';
        $booking->save();

        return redirect()->route('index.bookings')->with('success', 'Booking ditolak.');
    }

}