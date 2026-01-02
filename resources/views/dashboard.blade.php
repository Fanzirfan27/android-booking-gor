<h2>Dashboard</h2>
<p>Selamat datang, {{ Auth::user()->name }} ({{ Auth::user()->role }})</p>
<a href="{{ route('logout') }}">Logout</a>

@if(Auth::user()->role == 'admin')
    <p><a href="/admin-panel">Masuk Panel Admin</a></p>
@else
    <p><a href="/user-panel">Masuk Panel User</a></p>
@endif
