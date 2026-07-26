<?php

use App\Http\Controllers\Api\PacientController;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;

Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');

Route::get('/patients', [PacientController::class, 'index']);
