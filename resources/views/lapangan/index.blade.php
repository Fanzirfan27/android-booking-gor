<!DOCTYPE html>
<html>
<head>
    <title>Kelola Lapangan</title>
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
        .table thead th {
            background-color: #f1f5f9;
        }
    </style>
</head>
<body class="py-5">

<div class="container">
    <div class="card bg-white p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3><i class="bi bi-gear-fill text-primary me-2"></i>Data Lapangan</h3>
            <a href="{{ route('lapangan.create') }}" class="btn btn-success">
                <i class="bi bi-plus-circle me-1"></i> Tambah Lapangan
            </a>
        </div>

        @if(session('success'))
            <div class="alert alert-success"><i class="bi bi-check-circle me-1"></i> {{ session('success') }}</div>
        @endif

        <div class="table-responsive">
            <table class="table table-striped table-bordered align-middle">
                <thead>
                    <tr>
                        <th>Nama</th>
                        <th>Jenis</th>
                        <th style="width: 180px;">Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse ($lapangans as $lapangan)
                        <tr>
                            <td>{{ $lapangan->nama }}</td>
                            <td>{{ $lapangan->jenis }}</td>
                            <td>
                                <a href="{{ route('lapangan.edit', $lapangan->id) }}" class="btn btn-sm btn-warning">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </a>
                                <form action="{{ route('lapangan.destroy', $lapangan->id) }}" method="POST" class="d-inline" onsubmit="return confirm('Yakin ingin menghapus?')">
                                    @csrf
                                    @method('DELETE')
                                    <button class="btn btn-sm btn-danger">
                                        <i class="bi bi-trash3"></i> Hapus
                                    </button>
                                </form>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="3" class="text-center text-muted">Belum ada data lapangan.</td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>

        <div class="text-center mt-3">
            <a href="{{ route('admin.dashboard') }}" class="text-secondary">
                <i class="bi bi-arrow-left-circle"></i> Kembali ke Dashboard
            </a>
        </div>
    </div>
</div>

</body>
</html>
