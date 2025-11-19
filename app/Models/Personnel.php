<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Personnel extends Model
{
    protected $table = 'personnels';

    protected $fillable = [
        'code_pers',
        'nom_pers',
        'sexe_pers',
        'phone_pers',
        'login_pers',
        'pwd_pers',
        'type_pers',
    ];

    public $timestamps = true;
}
