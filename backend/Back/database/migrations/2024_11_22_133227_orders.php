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
        Schema::create('orders',function(Blueprint $table){
            $table->id();
            $table->enum('status',['canceled','delivering','delivered']);
            $table->string('location');
            $table->double('total_price');
            $table->enum('pay_method',['cash','credit card']);
            $table->foreignIdFor(User::class,'user_id')->constrained()->cascadeOnDelete();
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
