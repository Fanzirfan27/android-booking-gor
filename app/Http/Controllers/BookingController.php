<?php

namespace App\Http\Controllers;

use App\Models\Booking;
use Illuminate\Http\Request;

class BookingController extends Controller
{
    public function index()
{
    $bookings = Booking::with(['user', 'lapangan'])->get();

    $formatted = $bookings->map(function ($booking) {
        return [
                    'id' => $booking->id,
                    'user_id' => $booking->user_id,
                    'field_id' => $booking->field_id,
                    'nama_lapangan' => $booking->lapangan->nama ?? '-',
                    'tanggal' => $booking->tanggal,
                    'jam' => $booking->jam,
                    'status' => $booking->status,
                    'nama_user' => $booking->user->username ?? '-',
                ];
            });


    return response()->json($formatted);
}


    public function store(Request $request)
{
    $request->validate([
        'user_id' => 'required',
        'field_id' => 'required',
        'tanggal' => 'required|date',
        'jam' => 'required'
    ]);

    $exists = Booking::where('field_id', $request->field_id)
                ->where('tanggal', $request->tanggal)
                ->where('jam', $request->jam)
                ->exists();

    if ($exists) {
        return response()->json(['message' => 'Slot sudah dibooking!'], 400);
    }

    $booking = Booking::create([
        'user_id' => $request->user_id,
        'field_id' => $request->field_id,
        'tanggal' => $request->tanggal,
        'jam' => $request->jam,
        'status' => 'pending' // Default status
    ]);

    return response()->json(['message' => 'Booking berhasil', 'data' => $booking]);
}


   
    public function show($id)
    {
        $booking = Booking::find($id);

        if (!$booking) {
            return response()->json(['message' => 'Booking not found'], 404);
        }

        return response()->json($booking);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'field_id' => 'required',
            'tanggal' => 'required',
            'jam' => 'required',
            'status' => 'required'
        ]);

        $booking = Booking::find($id);

        if (!$booking) {
            return response()->json(['message' => 'Booking not found'], 404);
        }

        $booking->field_id = $request->field_id;
        $booking->tanggal = $request->tanggal;
        $booking->jam = $request->jam;
        $booking->status = $request->status;
        $booking->save();

        return response()->json([
            'message' => 'Booking updated successfully',
            'data' => $booking
        ]);
    }

    public function destroy($id)
    {
        $booking = Booking::find($id);

        if (!$booking) {
            return response()->json(['message' => 'Booking not found'], 404);
        }

        $booking->delete();

        return response()->json(['message' => 'Booking deleted successfully']);
    }
    public function getBookedSlots(Request $request) {
    $fieldId = $request->query('field_id');
    $tanggal = $request->query('tanggal');

    $slots = Booking::where('field_id', $fieldId)
                ->where('tanggal', $tanggal)
                ->pluck('jam');

    return response()->json($slots);
}
    public function getByUser($id)
    {
        $bookings = Booking::where('user_id', $id)
            ->with(['user:id,username', 'lapangan:id,nama']) // relasi eager loading
            ->get()
            ->map(function ($booking) {
                return [
                    'id' => $booking->id,
                    'user_id' => $booking->user_id,
                    'field_id' => $booking->field_id,
                    'nama_lapangan' => $booking->lapangan->nama ?? '-',
                    'tanggal' => $booking->tanggal,
                    'jam' => $booking->jam,
                    'status' => $booking->status,
                    'nama_user' => $booking->user->username ?? '-',
                ];
            });

        return response()->json($bookings);
    }
    public function approve($id)
{
    $booking = Booking::findOrFail($id);
    $booking->status = 'approved';
    $booking->save();

    return response()->json(['message' => 'Booking approved']);
}

public function reject($id)
{
    $booking = Booking::findOrFail($id);
    $booking->status = 'rejected';
    $booking->save();

    return response()->json(['message' => 'Booking rejected']);
}
public function getAllBookings()
{
    $bookings = Booking::with(['user', 'lapangan'])
        ->orderBy('tanggal')
        ->orderBy('jam')
        ->get()
        ->map(function ($booking) {
            return [
                'tanggal' => $booking->tanggal,
                'jam' => $booking->jam,
                'status' => $booking->status,
                'nama_user' => $booking->user->username ?? null,
                'nama_lapangan' => $booking->lapangan->nama ?? null,
            ];
        });

    return response()->json(['bookings' => $bookings]);
}

}


