<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Riwayat Booking</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f8;
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }
        th {
            background-color: #3498db;
            color: white;
        }
        tr:hover {
            background-color: #f1f1f1;
        }
        .back {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background: #2c3e50;
            color: white;
            padding: 8px 16px;
            border-radius: 6px;
        }
        .back:hover {
            background: #1a252f;
        }
    </style>
</head>
<body>

    <h2>Riwayat Booking Lapangan</h2>

    <table>
        <thead>
            <tr>
                <th>Nama Lapangan</th>
                <th>Tanggal</th>
                <th>Jam</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($bookings as $booking)
                <tr>
                    <td>{{ $booking->lapangan->nama ?? '-' }}</td>
                    <td>{{ $booking->tanggal }}</td>
                    <td>{{ $booking->jam }}</td>
                    <td>{{ ucfirst($booking->status) }}</td>
                </tr>
            @empty
                <tr>
                    <td colspan="4" style="text-align: center;">Belum ada booking.</td>
                </tr>
            @endforelse
        </tbody>
    </table>

    <a class="back" href="{{ url('/dashboard') }}">← Kembali ke Dashboard</a>

</body>
</html>
