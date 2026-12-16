<?php

namespace Tests\Feature;

use Database\Seeders\ShowcaseSeeder;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class ReadOnlyDemoTest extends TestCase
{
    use RefreshDatabase;

    public function test_demo_blocks_write_requests_but_keeps_pages_public(): void
    {
        config(['app.demo_read_only' => true]);
        $this->seed(ShowcaseSeeder::class);

        $this->post('/login')->assertForbidden();
        $this->get('/login')->assertOk();
    }
}
