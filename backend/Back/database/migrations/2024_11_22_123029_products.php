<?php

use App\Models\Category;
use App\Models\Shop;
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
        Schema::create('products',function(Blueprint $table) {
            $table->id();
            $table->string('name');
            $table->double('price');
            $table->double('quantity');
            $table->string('image');
            $table->foreignIdFor(Category::class,'category_id')->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Shop::class,'shop_id')->constrained()->cascadeOnDelete();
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
