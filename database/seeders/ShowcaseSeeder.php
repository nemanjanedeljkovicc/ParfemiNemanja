<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class ShowcaseSeeder extends Seeder
{
    public function run(): void
    {
        $this->call([
            MenuSeeder::class,
            RoleSeeder::class,
            CategorySeeder::class,
            BrandSeeder::class,
            PerfumeSeeder::class,
            TopbarSeeder::class,
        ]);
    }
}
