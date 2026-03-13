<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class Personnel extends Model
{
    protected $table = 'personnels';

    public $incrementing = false;
    protected $keyType = 'string';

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

    /**
     * Génère automatiquement un UUID lorsqu'on crée un nouveau personnel.
     */
    protected static function boot()
    {
        parent::boot();

        static::creating(function ($model) {
            if (! $model->getKey()) {
                $model->{$model->getKeyName()} = (string) Str::uuid();
            }
        });
    }
}
