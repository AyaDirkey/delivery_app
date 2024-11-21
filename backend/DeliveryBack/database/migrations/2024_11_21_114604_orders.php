<?php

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
        Schema::create('orders',function(Blueprint $table) {
            $table->id();
            $table->string('status');
            $table->string('location');
            $table->foreignIdFor(User::class,'user_id')->constrained()->cascadeOnDelete();
            $table->integer('total_price');
            $table->string('pay_method');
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
