<!DOCTYPE html>
<html>
<head>
    <title>Data Lapangan</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: #e9f3fa;
            font-family: 'Segoe UI', sans-serif;
        }
        .card {
            border-radius: 16px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .lapangan-card {
            transition: transform 0.2s ease-in-out;
        }
        .lapangan-card:hover {
            transform: scale(1.02);
        }
    </style>
</head>
<body class="py-5">

<div class="container">
    <div class="text-center mb-5">
        <h3>
            <i class="bi bi-building-fill-gear text-primary me-2"></i>
            Daftar Lapangan
        </h3>
        <p class="text-muted">Lihat semua lapangan yang tersedia untuk dibooking</p>
    </div>

    <div class="row">
        @forelse($lapangans as $lap)
            <div class="col-md-4 mb-4">
                <div class="card lapangan-card p-3 bg-white">
                    <div class="card-body">
                        <h5 class="card-title"><i class="bi bi-dribbble text-success me-1"></i> {{ $lap->nama }}</h5>
                        <p class="card-text">
                            <strong>Jenis:</strong> {{ $lap->jenis ?? '-' }}
                        </p>
                        <a href="{{ route('booking.form') }}" class="btn btn-outline-primary btn-sm">
                            <i class="bi bi-calendar2-check"></i> Booking Sekarang
                        </a>
                    </div>
                </div>
            </div>
        @empty
            <div class="col-12">
                <div class="alert alert-warning text-center">
                    <i class="bi bi-exclamation-triangle"></i> Belum ada data lapangan.
                </div>
            </div>
        @endforelse
    </div>

    <div class="text-center mt-4">
        <a href="{{ route('user.dashboard') }}" class="text-secondary">
            <i class="bi bi-arrow-left-circle"></i> Kembali ke Dashboard
        </a>
    </div>
</div>

</body>
</html>
