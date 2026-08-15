<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $fillable = [
        'name',
        'email',
        'password',
        'image_url',
        'role',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'password' => 'hashed',
    ];

    /* =======================
       العلاقات (نضيف فقط)
    ======================= */

    // المستخدم له عدة مفضلات
    public function favorites()
    {
        return $this->hasMany(Favorite::class);
    }

    // المستخدم له عدة تحميلات
    public function downloads()
    {
        return $this->hasMany(Download::class);
    }
}
