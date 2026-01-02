<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f8;
            color: #333;
        }
        .navbar {
            background-color: #2c3e50;
            padding: 1rem 2rem;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .navbar h2 {
            margin: 0;
            font-size: 20px;
        }
        .container {
            max-width: 960px;
            margin: 30px auto;
            background: white;
            padding: 2rem;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }
        .welcome {
            font-size: 18px;
            margin-bottom: 30px;
        }
        .menu {
            list-style: none;
            padding: 0;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
        }
        .menu li {
            background: #3498db;
            color: white;
            text-align: center;
            padding: 20px;
            border-radius: 8px;
            transition: transform 0.2s ease, background 0.2s ease;
        }
        .menu li:hover {
            transform: translateY(-5px);
            background: #2980b9;
        }
        .menu a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            display: block;
        }
        .logout {
            margin-top: 30px;
            display: inline-block;
            background: #e74c3c;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.2s ease;
        }
        .logout:hover {
            background: #c0392b;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <h2>Dashboard Admin</h2>
        <div>{{ $user->username }} ({{ $user->role }})</div>
    </div>

    <div class="container">
        <div class="welcome">
            Selamat datang di sistem manajemen penyewaan lapangan!
        </div>

        <ul class="menu">
            <li><a href="{{ route('lapangan.index.admin') }}">Kelola Lapangan</a></li>
            <li><a href="{{ route('harga.index') }}">Kelola Harga</a></li>
            <li><a href="{{ route('index.bookings') }}">Kelola Booking</a></li>
            <li><a href="{{ route('halaman.user') }}">Lihat User</a></li>
        </ul>

        <a class="logout" href="{{ route('logout') }}">Logout</a>
    </div>

</body>
</html>
