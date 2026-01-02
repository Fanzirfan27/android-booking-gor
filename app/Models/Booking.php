<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    use HasFactory;
    protected $table = 'bookings';
    protected $fillable = [
        'user_id',
        'field_id',
        'tanggal',
        'jam',
        'status',
    ];

    public function lapangan()
    {
        return $this->belongsTo(Lapangan::class , 'field_id');
    }
    public function user()
{
    return $this->belongsTo(User::class, 'user_id');
}
}
