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
        Schema::create('attr__categorie__vals', function (Blueprint $table) {
            $table->id();
            $table->string('val');
            $table->foreignId('id_attr_categorie')->references('id')->on('attr__categories')->onDelete('cascade');
            $table->foreignId('id_categorie')->references('id')->on('categories')->onDelete('cascade');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('attr__categorie__vals');
    }
};
