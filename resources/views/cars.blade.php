@extends('layouts.app')

@section('content')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card">
                <h1>Car Recommendations for User {{ $userId }}</h1>
                    <ul>
                        @foreach ($data as $el )
                                <li>{{ $el->name }}</li>
                        @endforeach
                    </ul>

                    
               
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
