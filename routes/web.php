<?php


use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\BookingViewController;
use App\Http\Controllers\LapanganViewController;
use App\Http\Controllers\DashboardViewController;
use App\Http\Controllers\HargaLapanganViewController;

Route::get('/', function () {
    return view('welcome');
});


Route::get('/dashboard', [DashboardViewController::class, 'redirect'])->name('dashboard');
Route::middleware(['auth', 'admin'])->group(function () {
    Route::get('/admin-panel', [DashboardViewController::class, 'admin'])->name('admin.dashboard');
    Route::get('/lapangan', [LapanganViewController::class, 'index'])->name('lapangan.index.admin');
    Route::get('/lapangan/create', [LapanganViewController::class, 'create'])->name('lapangan.create');
    Route::post('/lapangan', [LapanganViewController::class, 'store'])->name('lapangan.store');
    Route::get('/lapangan/{id}/edit', [LapanganViewController::class, 'edit'])->name('lapangan.edit');
    Route::put('/lapangan/{id}', [LapanganViewController::class, 'update'])->name('lapangan.update');
    Route::delete('/lapangan/{id}', [LapanganViewController::class, 'destroy'])->name('lapangan.destroy');

    Route::get('/harga-lapangan', [HargaLapanganViewController::class, 'index'])->name('harga.index');
    Route::get('/harga-lapangan/create', [HargaLapanganViewController::class, 'create'])->name('harga.create');
    Route::post('/harga-lapangan', [HargaLapanganViewController::class, 'store'])->name('harga.store');
    Route::get('/harga-lapangan/{id}/edit', [HargaLapanganViewController::class, 'edit'])->name('harga.edit');
    Route::put('/harga-lapangan/{id}', [HargaLapanganViewController::class, 'update'])->name('harga.update');
    Route::delete('/harga-lapangan/{id}', [HargaLapanganViewController::class, 'destroy'])->name('harga.destroy');

    Route::get('/kelola-booking', [BookingViewController::class, 'indexView'])->name('index.bookings');
    Route::put('/kelola-booking/{id}/approve', [BookingViewController::class, 'approve'])->name('admin.bookings.approve');
    Route::put('/kelola-booking/{id}/reject', [BookingViewController::class, 'reject'])->name('admin.bookings.reject');

    Route::get('/halaman/user', function () {return view('user');})->name('halaman.user');
});

Route::middleware(['auth', 'user'])->group(function () {
    Route::get('/user-panel', [DashboardViewController::class, 'user'])->name('user.dashboard');
    Route::get('/lapangan/view', [LapanganViewController::class, 'indexLapangan'])->name('lapangan.index.user');
    Route::get('/riwayat-booking', [BookingViewController::class, 'riwayatUser'])->name('user.riwayat');
    Route::get('/booking/form', [BookingViewController::class, 'create'])->name('booking.form');
    Route::post('/booking/store', [BookingViewController::class, 'storeForm'])->name('booking.store');
    
});



Route::get('/login', [AuthController::class, 'showLoginForm'])->name('login');
Route::post('/login', [AuthController::class, 'login']);

Route::get('/register', [AuthController::class, 'showRegisterForm'])->name('register');
Route::post('/register', [AuthController::class, 'register']);

Route::get('/logout', [AuthController::class, 'logout'])->name('logout');
