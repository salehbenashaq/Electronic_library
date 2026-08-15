<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Book extends Model
{
    protected $table = 'books';
    protected $primaryKey = 'id_book';

    protected $fillable = [
        'title',
        'author',
        'category_id',
        'cover_url',
        'pdf_url',
        'description',
        'size',
        'pages',
        'rating',
    ];

    // علاقة: الكتاب يتبع فئة
    public function category()
    {
        return $this->belongsTo(Category::class, 'category_id', 'id_category');
    }

    // علاقة: الكتاب له تحميلات
    public function downloads()
    {
        return $this->hasMany(Download::class, 'book_id', 'id_book');
    }

    // علاقة: الكتاب له مفضلات
    public function favorites()
    {
        return $this->hasMany(Favorite::class, 'book_id', 'id_book');
    }
}
