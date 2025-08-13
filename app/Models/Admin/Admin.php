<?php

namespace App\Models\Admin;

use Illuminate\Database\Eloquent\Model;

class Admin extends Model
{
    protected $fillable = ['name', 'password', 'email', 'role', 'phone', 'ip', 'login'];

}
