<?php

use App\Models\Product;
use App\Models\User;
use App\Models\Shop;
use App\Models\Category;
use App\Models\Order;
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
        Schema::create('break_table',function(Blueprint $table) {
            $table->foreignIdFor(User::class,'user_id')->nullable()->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Product::class,'product_id')->nullable()->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Shop::class,'shop_id')->nullable()->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Category::class,'category_id')->nullable()->constrained()->cascadeOnDelete();
            $table->foreignIdFor(Order::class,'order_id')->nullable()->constrained()->cascadeOnDelete();
            $table->integer('quantity')->nullable();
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
