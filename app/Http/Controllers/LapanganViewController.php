<?php

namespace App\Http\Controllers;

use App\Models\Lapangan;
use Illuminate\Http\Request;

class LapanganViewController extends Controller
{
    public function index()
    {
        $lapangans = Lapangan::all();
        return view('lapangan.index', compact('lapangans'));
    }

    public function create()
    {
        return view('lapangan.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'nama' => 'required',
            'jenis' => 'required'
        ]);

        Lapangan::create($request->only('nama', 'jenis'));
        return redirect()->route('lapangan.index.admin')->with('success', 'Lapangan ditambahkan');
    }

    public function edit($id)
    {
        $lapangan = Lapangan::findOrFail($id);
        return view('lapangan.edit', compact('lapangan'));
    }

    public function update(Request $request, $id)
    {
        $request->validate([
            'nama' => 'required',
            'jenis' => 'required'
        ]);

        $lapangan = Lapangan::findOrFail($id);
        $lapangan->update($request->only('nama', 'jenis'));

        return redirect()->route('lapangan.index.admin')->with('success', 'Lapangan diperbarui');
    }

    public function destroy($id)
    {
        Lapangan::destroy($id);
        return redirect()->route('lapangan.index.admin')->with('success', 'Lapangan dihapus');
    }

    public function indexLapangan()
    {
        $lapangans = Lapangan::all();
        return view('user.lihat_lapangan', compact('lapangans'));
    }
}

