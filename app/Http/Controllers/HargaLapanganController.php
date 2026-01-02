<?php

namespace App\Http\Controllers;

use App\Models\HargaLapangan;
use Illuminate\Http\Request;

class HargaLapanganController extends Controller
{
    public function index()
    {
        return response()->json(HargaLapangan::all());
    }

    public function store(Request $request)
    {
        $request->validate([
            'field_id' => 'required',
            'jam_mulai' => 'required',
            'jam_selesai' => 'required',
            'harga' => 'required'
        ]);

        $hargaLapangan = HargaLapangan::create([
            'field_id' => $request->field_id,
            'jam_mulai' => $request->jam_mulai,
            'jam_selesai' => $request->jam_selesai,
            'harga' => $request->harga
        ]);

        return response()->json([
            'message' => 'HargaLapangan created successfully',
            'data' => $hargaLapangan
        ], 201);
    }

    public function show($id)
    {
        $hargaLapangan = HargaLapangan::find($id);

        if (!$hargaLapangan) {
            return response()->json(['message' => 'HargaLapangan not found'], 404);
        }

        return response()->json($hargaLapangan);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'field_id' => 'required',
            'jam_mulai' => 'required',
            'jam_selesai' => 'required',
            'harga' => 'required'
        ]);

        $hargaLapangan = HargaLapangan::find($id);

        if (!$hargaLapangan) {
            return response()->json(['message' => 'HargaLapangan not found'], 404);
        }

        $hargaLapangan->field_id = $request->field_id;
        $hargaLapangan->jam_mulai = $request->jam_mulai;
        $hargaLapangan->jam_selesai = $request->jam_selesai;
        $hargaLapangan->harga = $request->harga;
        $hargaLapangan->save();

        return response()->json([
            'message' => 'HargaLapangan updated successfully',
            'data' => $hargaLapangan
        ]);
    }

    public function destroy($id)
    {
        $hargaLapangan = HargaLapangan::find($id);

        if (!$hargaLapangan) {
            return response()->json(['message' => 'HargaLapangan not found'], 404);
        }

        $hargaLapangan->delete();

        return response()->json(['message' => 'HargaLapangan deleted successfully']);
    }

public function getByFieldAndJam(Request $request) {
    $fieldId = $request->query('field_id');
    $jam = $request->query('jam'); // format jam, misal '10:00:00'

    $harga = HargaLapangan::where('field_id', $fieldId)
                ->whereTime('jam_mulai', '<=', $jam)
                ->whereTime('jam_selesai', '>', $jam)
                ->first();

    if ($harga) {
        return response()->json(['harga' => $harga->harga]);
    } else {
        return response()->json(['message' => 'Not found'], 404);
    }
}


}
