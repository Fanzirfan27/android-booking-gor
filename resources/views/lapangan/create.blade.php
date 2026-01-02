<!DOCTYPE html>
<html>
<head>
    <title>Tambah Lapangan</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <!-- Bootstrap CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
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
    </style>
</head>
<body class="py-5">

<div class="container">
    <div class="card p-4 bg-white col-md-6 mx-auto">
        <h3 class="mb-4 text-center">
            <i class="bi bi-plus-circle-fill text-success me-2"></i> Tambah Lapangan
        </h3>

        <form action="{{ route('lapangan.store') }}" method="POST">
            @csrf

            <div class="mb-3">
                <label class="form-label">Nama Lapangan</label>
                <input type="text" name="nama" class="form-control" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Jenis Lapangan</label>
                <select name="jenis" class="form-select" required>
                    <option value="">-- Pilih Jenis --</option>
                    <option value="futsal">Futsal</option>
                    <option value="basket">Basket</option>
                    <option value="voli">Voli</option>
                </select>
            </div>
            <div class="d-grid">
                <button type="submit" class="btn btn-success">
                    <i class="bi bi-save-fill me-1"></i> Simpan
                </button>
            </div>
        </form>

        <div class="text-center mt-3">
            <a href="{{ route('lapangan.index.admin') }}" class="text-secondary">
                <i class="bi bi-arrow-left-circle"></i> Kembali ke Daftar
            </a>
        </div>
    </div>
</div>

</body>
</html>
