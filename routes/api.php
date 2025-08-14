<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ApiLoginController;
use App\Http\Controllers\CarController;
use App\Http\Controllers\RateController;
use App\Http\Controllers\CommentController;


/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| is assigned the "api" middleware group. Enjoy building your API!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::post('/login', [ApiLoginController::class, 'login']);
Route::post('/register', [ApiLoginController::class, 'registerApi']);

Route::get('/list/car', [CarController::class, 'ListCar']);
Route::get('/list/car/{id}', [CarController::class, 'DetailCar']);

Route::get('/list/recomendation/{id}/{brand}', [RateController::class, 'Recommendations']);
Route::post('/rating', [RateController::class, 'Rate']);
Route::post('/comment', [CommentController::class, 'Comment']);





