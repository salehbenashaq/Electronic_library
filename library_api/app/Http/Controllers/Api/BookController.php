<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Book;

class BookController extends Controller
{
    /**
     * Display a listing of the resource.
     */




public function index()
{
    $books = Book::all()->map(function ($book) {
        return [
            'id_book' => $book->id_book,
            'title'       => $book->title,
            'author'      => $book->author ?? 'غير محدد',
            'category_id' => $book->category_id,
            'cover_url'   => $book->cover_url
                ? asset('storage/covers/' . $book->cover_url)
                : null,
            'pdf_url'     => $book->pdf_url
                ? asset('storage/pdfs/' . $book->pdf_url)
                : null,
        ];
    });

    return response()->json([
        'data' => $books
    ]);
}
//     'id_book' => $book->id_book,
//     'title' => $book->title,
//     'author' => $book->author,
//     'category_id' => $book->category_id,


//     'cover_url' => $book->cover_url
//         ? asset('storage/covers/' . $book->cover_url)
//         : null,

//        // 'description' => $book->description,
//         // 'pdf_url' => $book->pdf_url
//         // ? asset('storage/pdfs/' . $book->pdf_url)
//         // : null,

//     // 'size' => $ook->size,
//     // 'pages' => $book->pages,
//     // 'rating' => $book->rating,
//     // 'created_at' => $book->created_at,
//     // 'updated_at' => $book->updated_at,
// ]);


//     }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    $request->validate([
            'title' => 'required|string',
            'author' => 'required|string',
            'category_id' => 'required|integer|exists:categories,id',
            'description' => 'nullable|string',
            'pdf_url' => 'nullable|string',
            'cover_url' => 'nullable|string',
        ]);

        $book = Book::create([
            'title' => $request->title,
            'author' => $request->author,
            'category_id' => $request->category_id,
            'description' => $request->description,
            'pdf_url' => $request->pdf_url,
            'cover_url' => $request->cover_url,
        ]);

        return response()->json($book, 201);

    }

    /**
     * Display the specified resource.
     */
   public function show(string $id)
{
    $book = Book::find($id);

    if (!$book) {
        return response()->json(['message' => 'الكتاب غير موجود'], 404);
    }

    return response()->json([
        'pdf_url'     => $book->pdf_url
            ? asset('storage/pdfs/' . $book->pdf_url)
            : null,
        'description' => $book->description,
        'size'        => $book->size,
        'rating'      => $book->rating,
        'pages'       => $book->pages,
    ]);
}
    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    $book = Book::find($id);
        if (!$book) {
            return response()->json(['message' => 'الكتاب غير موجود'], 404);
        }
        $request->validate([
            'title' => 'required|string',
            'author' => 'required|string',
            'category_id' => 'required|integer|exists:categories,id',
            'description' => 'nullable|string',
            'pdf_url' => 'nullable|string',
            'cover_url' => 'nullable|string',
        ]);

        $book->update([
            'title' => $request->title,
            'author' => $request->author,
            'category_id' => $request->category_id,
            'description' => $request->description,
            'pdf_url' => $request->pdf_url,
            'cover_url' => $request->cover_url,
        ]);

        return response()->json($book);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    $book = Book::find($id);
        if (!$book) {
            return response()->json(['message' => 'الكتاب غير موجود'], 404);
        }
        $book->delete();
        return response()->json(['message' => 'تم حذف الكتاب بنجاح']);
    }
}
