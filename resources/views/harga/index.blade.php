<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Harga Lapangan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <h3 class="mb-4">Daftar Harga Lapangan</h3>

    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    <a href="{{ route('harga.create') }}" class="btn btn-primary mb-3">
        + Tambah Harga
    </a>

    <table class="table table-bordered bg-white">
        <thead class="table-light">
            <tr>
                <th>Lapangan</th>
                <th>Jam Mulai</th>
                <th>Jam Selesai</th>
                <th>Harga</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            @foreach($hargas as $h)
                <tr>
                    <td>{{ $h->lapangan->nama ?? 'N/A' }}</td>
                    <td>{{ $h->jam_mulai }}</td>
                    <td>{{ $h->jam_selesai }}</td>
                    <td>Rp {{ number_format($h->harga, 0, ',', '.') }}</td>
                    <td>
                        <a href="{{ route('harga.edit', $h->id) }}" class="btn btn-sm btn-warning">Edit</a>
                        <form action="{{ route('harga.destroy', $h->id) }}" method="POST" style="display:inline;">
                            @csrf @method('DELETE')
                            <button onclick="return confirm('Yakin hapus?')" class="btn btn-sm btn-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
    <div class="text-center mt-3">
            <a href="{{ route('admin.dashboard') }}" class="text-secondary">
                <i class="bi bi-arrow-left-circle"></i> Kembali ke Dashboard
            </a>
        </div>
</div>


</body>
</html>
