<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class HargaLapangan extends Model
{
    use HasFactory;
    protected $table = 'harga_lapangan';
    protected $fillable = [
        'field_id',
        'jam_mulai',
        'jam_selesai',
        'harga',
    ];

    public function lapangan()
{
    return $this->belongsTo(Lapangan::class, 'field_id');
}

}
