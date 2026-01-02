<?php

use App\Models\Lapangan;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\UserController;
use App\Http\Controllers\BookingController;
use App\Http\Controllers\LapanganController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\HargaLapanganController;
use App\Models\Booking;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/
Route::get('view-users', [UserController::class, 'view'])->name('users.view');
Route::get('/users', [UserController::class, 'index']);
Route::post('/register', [UserController::class, 'register']);
Route::post('/login', [UserController::class, 'login']);
Route::delete('/users/{id}', [UserController::class, 'destroy']);

// lapangan routes
Route::get('/lapangan', [LapanganController::class, 'index']);
Route::post('/lapangan', [LapanganController::class, 'store']);
Route::put('/lapangan/{id}', [LapanganController::class, 'update']);
Route::delete('/lapangan/{id}', [LapanganController::class, 'destroy']);

    // HargaLapangan routes
    Route::get('/harga-lapangan', [HargaLapanganController::class, 'index']);
    Route::post('/harga-lapangan', [HargaLapanganController::class, 'store']);
    Route::get('/harga-lapangan/{id}', [HargaLapanganController::class, 'show']);
    Route::put('/harga-lapangan/{id}', [HargaLapanganController::class, 'update']);
    Route::delete('/harga-lapangan/{id}', [HargaLapanganController::class, 'destroy']);

    Route::get('/bookings', [BookingController::class, 'index']);
    // routes/api.php
Route::put('/bookings/{id}/approve', [BookingController::class, 'approve']);
Route::put('/bookings/{id}/reject', [BookingController::class, 'reject']);

    
Route::middleware('auth:sanctum')->group(function () {

    // routes/api.php
Route::get('/dashboard-stats', [DashboardController::class, 'stats']);
Route::get('/all-bookings', [BookingController::class, 'GetAllBookings']);


    // User routes yang perlu proteksi
    
    Route::get('/users/{id}', [UserController::class, 'show']);
    Route::put('/users/{id}', [UserController::class, 'update']);
    Route::post('/users/{id}/upload-photo', [UserController::class, 'uploadPhoto']);


    // Lapangan routes
    Route::get('/lapangan-with-prices', [LapanganController::class, 'indexWithPrices']);
    
    Route::get('/lapangan/{id}', [LapanganController::class, 'show']);
    // Bookings routes
    Route::post('/bookings', [BookingController::class, 'store']);
    Route::get('/bookings/{id}', [BookingController::class, 'show']);
    Route::put('/bookings/{id}', [BookingController::class, 'update']);
    Route::delete('/bookings/{id}', [BookingController::class, 'destroy']);


    // booking jadwal
    Route::get('/user', [UserController::class, 'getByEmail']);
    Route::get('/booked-slots', [BookingController::class, 'getBookedSlots']);
    Route::get('/harga-lapangan-by-jam', [HargaLapanganController::class, 'getByFieldAndJam']);
    //riwayat booking
    Route::get('/bookings/user/{id}', [BookingController::class, 'getByUser']);
});
