<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Location>
 */
class LocationFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        // return [
        //     'longitude' => fake()->longitude(),
        //     'langitude' => fake()->longitude(),
        //     'city' => fake()->city,
        //     'street' => fake()->streetName()
        // ];
    }
}
