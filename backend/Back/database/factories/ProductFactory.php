<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use App\Models\Shop;
use App\Models\Category;
/**
 * @extends \Illuminate\Database\Eloquent\Factories\Factory<\App\Models\Product>
 */
class ProductFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        // $shop_id = Shop::inRandomOrder()->take(1)->pluck('id');
        // $category_id = Category::inRandomOrder()->take(1)->pluck('id');
        // return [
        //     'name' => fake()->name,
        //     'price' => fake()->numberBetween(1,100),
        //     'quantity' => fake()->numberBetween(1,100),
        //     'image' => $this->faker->imageUrl(640, 480, 'shops', true, 'Faker'), 
        //     'discount' => fake()->numberBetween(10,70),
        //     'shop_id' => $shop_id[0],
        //     'category_id' => $category_id[0]
        // ];
    }
}
