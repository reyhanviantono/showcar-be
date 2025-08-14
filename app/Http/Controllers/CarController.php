<?php

namespace App\Http\Controllers;

use App\Car;
use Illuminate\Http\Request;

class CarController extends Controller
{
    public function ListCar()  {
        try {
            $list =  Car::with('ratings')->get()->map(function ($car) {
                $averageRating = $car->ratings->avg('rating');
                $car->average_rating = round($averageRating); // Membulatkan ke angka bulat terdekat
                return $car;
        });
            return response()->json([
                'message'=> 'succes get car',
                'data'=> $list
            ], 200);
        } catch (\Throwable $th) {
            return response()->json([
                'message'=> $th->getMessage(),
            ], 500);
        }
      
    }

    public function DetailCar($id)  {
        try {
            $car = Car::with(['ratings', 'comments.user'])->where('id', $id)->first();

            if ($car) {
                $averageRating = $car->ratings->avg('rating');
                $car->average_rating = round($averageRating); 
            } else {
                $car = null;
            }
            return response()->json([
                'message'=> 'succes get car',
                'data'=> $car
            ], 200);
        } catch (\Throwable $th) {
            return response()->json([
                'message'=> $th->getMessage(),
            ], 500);
        }
      
    }
}
