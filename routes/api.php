
<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\FiliereController;

Route::apiResource("filieres", FiliereController::class, [
    'only' => ['index','store','show','update','destroy']
]);

Route::get('/filieres/search', [FiliereController::class, 'search']);
