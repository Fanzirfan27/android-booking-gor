
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Data User</title>

    {{-- JQUERY dibutuhkan oleh Bootstrap dan DataTable --}}
    <script src="https://code.jquery.com/jquery-3.7.0.min.js"
        integrity="sha256-2Pmvv0kuTBOenSvLm6bvfBSSHrUJ+3A7x6P5Ebd07/g="
        crossorigin="anonymous"></script>

    {{-- DataTable jQuery --}}
    <script src="https://cdn.datatables.net/1.13.4/js/jquery.dataTables.js"></script>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.4/css/jquery.dataTables.css"/>

    {{-- Bootstrap --}}
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" 
        integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDun1/OZv93DB7Ln/533i8e/mZXLi/P+" 
        crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" 
        integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" 
        crossorigin="anonymous">
</head>
<body>

    <div class="container mt-5">
        <h2>Data User</h2>
        <table id="tableUser" class="table table-striped display">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Username</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Foto</th>
                </tr>
            </thead>
            <tbody></tbody>
        </table>
    </div>

    <script>
        $(document).ready(function () {
            $('#tableUser').DataTable({
                ajax: {
                    url: '{{ route("users.view") }}',
                    dataSrc: ''
                },
                columns: [
                    {data: 'id', name: 'ID'},
                    {data: 'username', name: 'Username'},
                    {data: 'email', name: 'Email'},
                    {data: 'role', name: 'Role'},
                    {data: 'photo_url', name: 'Foto'}
                ]
            });
        });
    </script>

</body>
</html>

