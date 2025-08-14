<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" href="{{  secure_asset('image/g.png') }}" type="image/png">
    <title>GoCaRate</title>

    {{-- pake ini production --}}
    {{-- <link rel="stylesheet" href="{{ secure_asset('build/static/css/main.70eecc6f.css') }}"> --}} 
    {{-- ===== --}}
    <link rel="stylesheet" href="{{ asset('build/static/css/main.70eecc6f.css') }}">

</head>
<body>
    <div id="root"></div>
    {{-- pake ini production --}}
    {{-- <script src="{{ secure_asset('build/static/js/main.179de058.js') }}"></script> --}}
    {{-- ===== --}}
    <script src="{{ asset('build/static/js/main.179de058.js') }}"></script>

</body>
</html>
