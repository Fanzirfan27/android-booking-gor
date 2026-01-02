<?php
namespace App\Http\Controllers;

use App\Models\HargaLapangan;
use App\Models\Lapangan;
use Illuminate\Http\Request;

class HargaLapanganViewController extends Controller
{
    public function index()
    {
        $hargas = HargaLapangan::with('lapangan')->get();
        return view('harga.index', compact('hargas'));
    }

    public function create()
    {
        $lapangans = \App\Models\Lapangan::all();
        return view('harga.create', compact('lapangans'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'field_id' => 'required',
            'jam_mulai' => 'required',
            'jam_selesai' => 'required',
            'harga' => 'required|numeric'
        ]);

        HargaLapangan::create($request->all());
        return redirect()->route('harga.index')->with('success', 'Harga berhasil ditambahkan.');
    }

    public function edit($id)
    {
        $harga = HargaLapangan::findOrFail($id);
        $lapangans = \App\Models\Lapangan::all();
        return view('harga.edit', compact('harga', 'lapangans'));
    }

    public function update(Request $request, $id)
    {
        $harga = HargaLapangan::findOrFail($id);
        $harga->update($request->all());
        return redirect()->route('harga.index')->with('success', 'Harga berhasil diperbarui.');
    }

    public function destroy($id)
    {
        $harga = HargaLapangan::findOrFail($id);
        $harga->delete();
        return redirect()->route('harga.index')->with('success', 'Harga berhasil dihapus.');
    }
}
