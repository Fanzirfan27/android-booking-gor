<?php

namespace App\Http\Controllers;

use App\Models\User;
use Illuminate\Support\Str;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Storage;

class UserController extends Controller
{
    public function index()
    {
        return response()->json(User::all());
    }

    public function store(Request $request)
    {
        $request->validate([
            'username' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required',
            'role' => 'required'
        ]);

        $user = User::create([
            'username' => $request->username,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role' => $request->role,
        ]);

        return response()->json([
            'message' => 'User created successfully',
            'data' => $user
        ], 201);
    }

    public function show($id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json(['message' => 'User not found'], 404);
        }
// Tambahkan URL lengkap ke foto jika ada
        $photoUrl = $user->photo ? asset('storage/photos/' . $user->photo) : null;

        return response()->json([
            'id' => $user->id,
            'username' => $user->username,
            'email' => $user->email,
            'role' => $user->role,
            'photo_url' => $photoUrl,
        ]);
        }


    public function update(Request $request, $id)

{
    $request->validate([
        'username' => 'required|string|max:255',
        'email' => 'required|email',
    ]);

    $user = User::findOrFail($id);
    $user->update($request->only('username', 'email'));

    return response()->json(['message' => 'User updated', 'user' => $user], 200);
}


    public function destroy($id)
    {
        $user = User::find($id);

        if (!$user) {
            return response()->json(['message' => 'User not found'], 404);
        }

        $user->delete();

        return response()->json(['message' => 'User deleted successfully']);
    }

    public function register(Request $request)
    {
        $request->validate([
            'username' => 'required',
            'email' => 'required|email|unique:users',
            'password' => 'required',
            'role' => 'in:user,admin',
        ]);

        $user = User::create([
            'username' => $request->username,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'role' => $request->role ?? 'user', // Default role to 'user' if not provided
        ]);

        return response(['user' => $user, 'message' => 'Registrasi berhasil'], 201);
    }

public function login(Request $request)
{
    $request->validate([
        'email' => 'required|email',
        'password' => 'required',
    ]);

    $user = User::where('email', $request->email)->first();

    if (!$user || !Hash::check($request->password, $user->password)) {
        return response()->json(['message' => 'Email atau password salah'], 401);
    }

    // Buat token baru
    $token = $user->createToken('auth_token')->plainTextToken;

    return response()->json([
        'message' => 'Login berhasil',
        'user' => [
            'id' => $user->id,
            'username' => $user->username,
            'email' => $user->email,
            'role' => $user->role,
        ],
        'access_token' => $token,
        'token_type' => 'Bearer',
    ]);
}



public function uploadPhoto(Request $request, $id)
{
    $user = User::findOrFail($id);

    // Validasi input photo berupa string Base64
    $request->validate([
        'photo' => 'required|string',
    ]);

    $base64Image = $request->photo;

    // Pisahkan header (jika ada) dari Base64 data
    if (preg_match('/^data:image\/(\w+);base64,/', $base64Image, $type)) {
        $base64Image = substr($base64Image, strpos($base64Image, ',') + 1);
        $extension = strtolower($type[1]); // jpeg, png, etc
    } else {
        // Default extension kalau tidak ada header
        $extension = 'png';
    }

    // Decode Base64
    $image = base64_decode($base64Image);

    if ($image === false) {
        return response()->json(['message' => 'Base64 tidak valid'], 400);
    }

    // Buat nama file unik
    $filename = 'user_' . $id . '_' . Str::random(10) . '.' . $extension;

    // Simpan file ke public/storage/photos
    Storage::disk('public')->put("photos/$filename", $image);

    // Simpan nama file ke database
    $user->photo = $filename;
    $user->save();

    return response()->json([
        'message' => 'Foto berhasil diunggah',
        'photo_url' => asset('storage/photos/' . $filename),
    ]);
}
    public function view()
{
    $baseUrl = url('/storage/photos');

    return DB::select("
        SELECT id, username, email, role,
        CONCAT('<img src=\"{$baseUrl}/', photo, '\" height=\"100\">') AS photo_url
        FROM users
    ");
}

public function getByEmail(Request $request) {
    $email = $request->query('email');
    $user = User::where('email', $email)->first();

    if ($user) {
        return response()->json($user);
    } else {
        return response()->json(['message' => 'User not found'], 404);
    }
}



}
