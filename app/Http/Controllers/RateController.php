<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Car;
use App\Helpers\PearsonCorrelation;
use App\Rating;
use Illuminate\Support\Facades\DB;

class RateController extends Controller
{

    public function Rate(Request $request)
    {
        try {
            $userId = $request->userId;
            $carId = $request->carsId;
            $rating = $request->rating;

            // Cek apakah sudah ada rating untuk user & mobil ini
            $check = DB::table("ratings")
                ->where("user_id", $userId)
                ->where("car_id", $carId)
                ->first();

            if ($check) {
                // Kalau sudah ada → update rating
                DB::table("ratings")
                    ->where("user_id", $userId)
                    ->where("car_id", $carId)
                    ->update([
                        "rating" => $rating
                    ]);
            } else {
                // Kalau belum ada → insert baru
                DB::table("ratings")->insert([
                    "user_id" => $userId,
                    "car_id" => $carId,
                    "rating" => $rating
                ]);
            }

            return response()->json([
                'message' => "Success",
            ], 200);

        } catch (\Throwable $th) {
            return response()->json([
                'message' => $th->getMessage(),
            ], 500);
        }
        

    }

    public function Recommendations($carsId, $brand)
    {
        // hitung hasil kemiripan
        $hitung_kemiripan = self::kalkulasiSimilarities($brand);
        
        // Ambil kemiripan untuk mobil tertentu
        $recommendations = $hitung_kemiripan[$carsId] ?? [];

         // Urutkan rekomendasi berdasarkan kemiripan
        arsort($recommendations);

        // Ambil ID mobil yang direkomendasikan
        $recommenCarsId = array_keys(array_slice($recommendations, 0, 10, true));

         // mencari query berdasarkan id yang direkomendasikan denan mesortir maksimal 5 data 
        $hasilRekomendasi =  Car::with('ratings')->whereIn('id', $recommenCarsId)->take(5)->get()->map(function ($car) {
            // menhitung rata-rata ratin mobil
            $averageRating = $car->ratings->avg('rating');
            // Membulatkan ke angka bulat terdekat
            $car->average_rating = round($averageRating); 
            return $car;
    });

        return response()->json([
            "message" => 'success get recomendation',
            "data" => $hasilRekomendasi,
            "liat_hasil" => $hitung_kemiripan,
        ], 200);
     
    }


    private static  function kalkulasiSimilarities($brand)
    {
        $cars = Car::with('ratings')->where("brand", $brand)->get();
        $carRatings = $cars->mapWithKeys(function ($car) {
            return [$car->id => $car->ratings->pluck('rating', 'user_id')];
        });
        $carSimilarities = [];
        foreach ($carRatings as $carIdA => $ratingsA) {
            foreach ($carRatings as $carIdB => $ratingsB) {
                if ($carIdA == $carIdB) continue;

                $similarity = PearsonCorrelation::hitungKolerasi($ratingsA, $ratingsB);
                $carSimilarities[$carIdA][$carIdB] = $similarity;
            }
        }
        return $carSimilarities;
    }

}
