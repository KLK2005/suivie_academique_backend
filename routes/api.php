
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\FiliereController;
use App\Http\Controllers\NiveauController;
use App\Http\Controllers\UeController;
use App\Http\Controllers\EcController;
use App\Http\Controllers\SalleController;
use App\Http\Controllers\ProgrammationController;
use App\Http\Controllers\PersonnelController;


Route::apiResource("filieres", FiliereController::class, [
    'only' => ['index','store','show','update','destroy']
]);
Route::apiResource("niveaux", NiveauController::class);
Route::apiResource("Ue", UeController::class);
Route::apiResource("ec", EcController::class);
Route::apiResource("salles", SalleController::class);
Route::apiResource("programmations", ProgrammationController::class);
Route::apiResource("personnels", PersonnelController::class);

