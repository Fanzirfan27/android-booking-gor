<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Kelola Booking</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container py-5">
    <h2 class="mb-4">Kelola Booking Lapangan</h2>

    @if (session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    <table class="table table-bordered table-striped bg-white">
        <thead class="table-dark">
            <tr>
                <th>Nama Pengguna</th>
                <th>Lapangan</th>
                <th>Tanggal</th>
                <th>Jam</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($bookings as $booking)
                <tr>
                    <td>{{ $booking->user->username ?? '-' }}</td>
                    <td>{{ $booking->lapangan->nama ?? '-' }}</td>
                    <td>{{ $booking->tanggal }}</td>
                    <td>{{ $booking->jam }}</td>
                    <td>
                        @if ($booking->status === 'pending')
                            <span class="badge bg-warning text-dark">Pending</span>
                        @elseif ($booking->status === 'approved')
                            <span class="badge bg-success">Disetujui</span>
                        @elseif ($booking->status === 'rejected')
                            <span class="badge bg-danger">Ditolak</span>
                        @endif
                    </td>
                    <td>
                        @if ($booking->status === 'pending')
                            <form action="{{ route('admin.bookings.approve', $booking->id) }}" method="POST" class="d-inline">
                                @csrf
                                @method('PUT')
                                <button class="btn btn-success btn-sm">Setujui</button>
                            </form>

                            <form action="{{ route('admin.bookings.reject', $booking->id) }}" method="POST" class="d-inline">
                                @csrf
                                @method('PUT')
                                <button class="btn btn-danger btn-sm">Tolak</button>
                            </form>
                        @else
                            <span class="text-muted">-</span>
                        @endif
                    </td>
                </tr>
            @empty
                <tr>
                    <td colspan="6" class="text-center">Belum ada data booking.</td>
                </tr>
            @endforelse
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
