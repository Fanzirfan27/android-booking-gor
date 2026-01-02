<?php

namespace App\Http\Controllers;

use App\Models\Lapangan;
use Illuminate\Http\Request;

class LapanganController extends Controller
{
    public function index()
    {
        return response()->json(Lapangan::all());
    }

    public function store(Request $request)
    {
        $request->validate([
            'nama' => 'required',
            'jenis' => 'required'
        ]);

        $lapangan = Lapangan::create([
            'nama' => $request->nama,
            'jenis' => $request->jenis
        ]);

        return response()->json([
            'message' => 'Lapangan created successfully',
            'data' => $lapangan
        ], 201);
    }

    public function show($id)
    {
        $lapangan = Lapangan::find($id);

        if (!$lapangan) {
            return response()->json(['message' => 'Lapangan not found'], 404);
        }

        return response()->json($lapangan);
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'nama' => 'required',
            'jenis' => 'required'
        ]);

        $lapangan = Lapangan::find($id);

        if (!$lapangan) {
            return response()->json(['message' => 'Lapangan not found'], 404);
        }

        $lapangan->nama = $request->nama;
        $lapangan->jenis = $request->jenis;
        $lapangan->save();

        return response()->json([
            'message' => 'Lapangan updated successfully',
            'data' => $lapangan
        ]);
    }

    public function destroy($id)
    {
        $lapangan = Lapangan::find($id);

        if (!$lapangan) {
            return response()->json(['message' => 'Lapangan not found'], 404);
        }

        $lapangan->delete();

        return response()->json(['message' => 'Lapangan deleted successfully']);
    }

   

public function indexWithPrices()
{
    $lapangan = Lapangan::with('harga')->get();

    $data = $lapangan->map(function ($item) {
        // Ambil harga berdasar range waktu
        $hargaSiang = $item->harga->firstWhere('jam_mulai', '07:00:00')?->harga ?? 0;
        $hargaMalam = $item->harga->firstWhere('jam_mulai', '16:00:00')?->harga ?? 0;

        return [
            'id' => $item->id,
            'nama' => $item->nama,
            'jenis' => $item->jenis,
            'hargaSiang' => $hargaSiang,
            'hargaMalam' => $hargaMalam
        ];
    });

    return response()->json($data);
}



}
