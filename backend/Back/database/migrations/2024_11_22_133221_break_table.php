<?php

use App\Models\Category;
use App\Models\Product;
use App\Models\Shop;
use App\Models\User;
use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('break_table',function(Blueprint $table){
            $table->foreignIdFor(User::class,'user_id')->nullable();
            $table->foreignIdFor(Product::class,'product_id')->nullable();
            $table->foreignIdFor(Shop::class,'shop_id')->nullable();
            $table->foreignIdFor(Category::class,'category_id')->nullable();
            $table->double('quantity');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        //
    }
};
