<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\User>
 */
class UserFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        $fnames = ['احمد','سمير','جدعان','خزاعي'];
        $lnames = ['ابو قعقور','ابو مالحة','ابو طاقين','ابن بعجور'];
        return [
            'first_name' => $this->faker->firstName(),
            'last_name' => $this->faker->lastName(),
            'arabic_first_name' => $fnames[array_rand($fnames,1)],
            'arabic_last_name' => $lnames[array_rand($lnames,1)],
            'email' => $this->faker->email(),
            'number' => '093' . $this->faker->numerify('#######'),
            'password' => '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', // password
            'profile_picture' => $this->faker->imageUrl(640, 480, 'people', true, 'Faker'), 
            'otp' => null,
        ];
    }

    /**
     * Indicate that the model's email address should be unverified.
     *
     * @return $this
     */
    public function unverified(): static
    {
        return $this->state(fn (array $attributes) => [
            'email_verified_at' => null,
        ]);
    }
}
