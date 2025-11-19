<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Filiere;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Insérer 10 filières
        Filiere::insert([
            [
                'code_filiere' => 'FIL001',
                'label_filiere' => 'Informatique',
                'desc_filiere' => 'Filière informatique et systèmes d\'information',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL002',
                'label_filiere' => 'Gestion',
                'desc_filiere' => 'Filière gestion et administration des entreprises',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL003',
                'label_filiere' => 'Réseaux',
                'desc_filiere' => 'Filière réseaux et télécommunications',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL004',
                'label_filiere' => 'Développement Web',
                'desc_filiere' => 'Filière développement web et mobile',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL005',
                'label_filiere' => 'Data Science',
                'desc_filiere' => 'Filière science des données et analyse',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL006',
                'label_filiere' => 'Cybersécurité',
                'desc_filiere' => 'Filière cybersécurité et sécurité informatique',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL007',
                'label_filiere' => 'Cloud Computing',
                'desc_filiere' => 'Filière cloud et infrastructure distribuée',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL008',
                'label_filiere' => 'IA et Machine Learning',
                'desc_filiere' => 'Filière intelligence artificielle et apprentissage automatique',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL009',
                'label_filiere' => 'DevOps',
                'desc_filiere' => 'Filière DevOps et automatisation',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'code_filiere' => 'FIL010',
                'label_filiere' => 'Graphisme',
                'desc_filiere' => 'Filière design graphique et multimédia',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);

        // User::factory(10)->create();

        User::factory()->create([
            'name' => 'Test User',
            'email' => 'test@example.com',
        ]);
    }
}
