<?php

namespace App\Http\Controllers;

use App\Comment;
use Illuminate\Http\Request;

class CommentController extends Controller
{
    public function Comment(Request $request)
    {
        try {
            $userId = $request->input('userId');
            $carId = $request->input('carId'); 
            $message = $request->input('message');
            

            $data = [
                "user_id" => $userId,
                "car_id" => $carId,
                "message" => $message
            ];

            $resp = Comment::create($data);

            return response()->json([
                'message' => "Success",
                'data' => $resp,
            ], 200);
        } catch (\Throwable $th) {
            return response()->json([
                'message'=> $th->getMessage(),
                
            ], 500);
        }
        

    }
}
