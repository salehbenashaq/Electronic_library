<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Category;
use App\Models\Download;

class DownloadsController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
          $downloads = Download::all();
        return response()->json($downloads);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        //
    $request->validate([
            'user_id' => 'required|integer|exists:users,id',
            'book_id' => 'required|integer|exists:books,id',
        ]);
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
        $download = Download::find($id);
        if (!$download) {
            return response()->json(['message' => 'Download not found'], 404);
        }
        return response()->json($download);
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //

    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    $download = Download::find($id);
        if (!$download) {
            return response()->json(['message' => 'Download not found'], 404);


    }
        $download->delete();
        return response()->json(['message' => 'Download deleted successfully']);
}

}
