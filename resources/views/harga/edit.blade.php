<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Edit Harga Lapangan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-5">
    <h3 class="mb-4">Edit Harga Lapangan</h3>

    <form action="{{ route('harga.update', $harga->id) }}" method="POST" class="bg-white p-4 shadow rounded">
        @csrf
        @method('PUT')

        <div class="mb-3">
            <label class="form-label">Lapangan</label>
            <select name="field_id" class="form-select" required>
                <option value="">-- Pilih Lapangan --</option>
                @foreach($lapangans as $lap)
                    <option value="{{ $lap->id }}" {{ old('field_id', $harga->field_id) == $lap->id ? 'selected' : '' }}>
                        {{ $lap->nama }}
                    </option>
                @endforeach
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Jam Mulai</label>
            <select name="jam_mulai" class="form-select" required>
                <option value="07:00" {{ old('jam_mulai', $harga->jam_mulai) == '07:00' ? 'selected' : '' }}>07:00</option>
                <option value="16:00" {{ old('jam_mulai', $harga->jam_mulai) == '16:00' ? 'selected' : '' }}>16:00</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Jam Selesai</label>
            <select name="jam_selesai" class="form-select" required>
                <option value="16:00" {{ old('jam_selesai', $harga->jam_selesai) == '16:00' ? 'selected' : '' }}>16:00</option>
                <option value="22:00" {{ old('jam_selesai', $harga->jam_selesai) == '22:00' ? 'selected' : '' }}>22:00</option>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Harga</label>
            <input type="number" name="harga" class="form-control" value="{{ old('harga', $harga->harga) }}" required>
        </div>

        <button type="submit" class="btn btn-primary">Update</button>
        <a href="{{ route('harga.index') }}" class="btn btn-secondary">Kembali</a>
    </form>
</div>
</body>
</html>
