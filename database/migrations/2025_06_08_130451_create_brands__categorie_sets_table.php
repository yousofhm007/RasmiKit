<?php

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
        Schema::create('brands__categorie_sets', function (Blueprint $table) {
            $table->id();
            $table->foreignId('id_categorie')->references('id')->on('categories')->onDelete('cascade');
            $table->foreignId('id_brands_categorie')->references('id')->on('brands')->onDelete('cascade');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('brands__categorie_sets');
    }
};
