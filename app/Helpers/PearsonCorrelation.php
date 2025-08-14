<?php


namespace App\Helpers;

class PearsonCorrelation {
        public static function hitungKolerasi( $ratingsA,  $ratingsB )
        {
            // mengambil user yang memberikan rating untuk kedua mobil
            $user = $ratingsA->keys()->intersect($ratingsB->keys());

              // jika tidak ada user menggembalikan nilai 0
            if ($user->isEmpty()) return 0.0;

            // hitung jumlah user memberikan rating
            $n = $user->count();
            if ($n == 0) return 0.0;

             // hitung rating rata-rata untuk masing-masing mobil
            $jumlahA = $user->sum(fn($userId) => $ratingsA[$userId]);
            $jumlahB = $user->sum(fn($userId) => $ratingsB[$userId]);
            
            // hitung jumlah kuadrat rating untuk masing-masing mobil
            $jumlahA2 = $user->sum(fn($userId) => $ratingsA[$userId] ** 2);
            $jumlahB2 = $user->sum(fn($userId) => $ratingsB[$userId] ** 2);
            
            // hitung jumlah mobil rating dari ke 2 masing-masing mobil
            $jumlah = $user->sum(fn($userId) => $ratingsA[$userId] * $ratingsB[$userId]);
            
            // hitung numerator
            $numerator = $jumlah - (($jumlahA * $jumlahB) / $n);

            // hitung denominator
            $denominator = sqrt(($jumlahA2 - ($jumlahA ** 2) / $n) * ($jumlahB2 - ($jumlahB ** 2) / $n));
            
             // jika denominator tidak nol, kembalikan korelasi, jika tidak kembalikan 0.0
            return $denominator != 0 ? $numerator / $denominator : 0.0;
        
        }

    

}
