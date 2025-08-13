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
        Schema::create('products', function (Blueprint $table) {
            $table->id();
            $table->string('title');
            $table->string('title_seo');
            $table->text('album');
            $table->text('price');
            $table->string('date');
            $table->integer('off');
            $table->string('property',2000);
            $table->string('amazing_date');
            $table->enum('amazing',[0,1]);
            $table->longText('description');
            $table->string('description_seo');
            $table->text('description_small');

            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('products');
    }
};
