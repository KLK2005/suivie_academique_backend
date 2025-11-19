<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Programmation extends Model
{
    protected $table = 'programmations';

    protected $primaryKey = ['code_ec', 'num_salle', 'code_pers'];

    public $incrementing = false;

    protected $keyType = 'string';

    protected $fillable = [
        'code_ec',
        'num_salle',
        'code_pers',
        'date',
        'heure_debut',
        'heure_fin',
        'nbre_heure',
        'status',
    ];

    public $timestamps = true;

    public function ec()
    {
        return $this->belongsTo(Ec::class, 'code_ec', 'code_ec');
    }

    public function salle()
    {
        return $this->belongsTo(Salle::class, 'num_salle', 'num_sale');
    }

    public function personnel()
    {
        return $this->belongsTo(Personnel::class, 'code_pers', 'code_pers');
    }
}
