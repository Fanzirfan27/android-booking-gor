<!DOCTYPE html>
<html>
<head>
    <title>Form Booking Lapangan</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Icon Bootstrap -->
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
        .form-label {
            font-weight: 600;
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center min-vh-100">

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-7">
                <div class="card p-4 bg-white">
                    <h3 class="mb-4 text-center">
                        <i class="bi bi-calendar-check-fill text-primary me-2"></i>
                        Booking Lapangan
                    </h3>

                    @if(session('success'))
                        <div class="alert alert-success"><i class="bi bi-check-circle me-1"></i> {{ session('success') }}</div>
                    @endif

                    @if(session('error'))
                        <div class="alert alert-danger"><i class="bi bi-x-circle me-1"></i> {{ session('error') }}</div>
                    @endif

                    <form method="POST" action="{{ route('booking.store') }}">
                        @csrf

                        <div class="mb-3">
                            <label for="field_id" class="form-label">Pilih Lapangan</label>
                            <select name="field_id" class="form-select" required>
                                <option value="">-- Pilih Lapangan --</option>
                                @foreach($lapangan as $lap)
                                    <option value="{{ $lap->id }}">{{ $lap->nama }}</option>
                                @endforeach
                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="tanggal" class="form-label">Tanggal Booking</label>
                            <input type="date" name="tanggal" class="form-control" min="{{ date('Y-m-d') }}" required>
                        </div>

                        <div class="mb-3">
                            <label for="jam" class="form-label">Jam</label>
                            <select name="jam" class="form-select" required>
                                <option value="">-- Pilih Jam --</option>
                                @foreach(['08:00','09:00','10:00','11:00','13:00','14:00','15:00','16:00','17:00','19:00','20:00','21:00'] as $jam)
                                    <option value="{{ $jam }}">{{ $jam }}</option>
                                @endforeach
                            </select>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-primary">
                                <i class="bi bi-send-check-fill me-1"></i> Booking Sekarang
                            </button>
                        </div>
                    </form>

                    <div class="text-center mt-3">
                        <a href="{{ route('user.dashboard') }}" class="text-secondary">
                            <i class="bi bi-arrow-left-circle"></i> Kembali
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

</body>
</html>
