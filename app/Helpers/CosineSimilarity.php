<?php


namespace App\Helpers;

class CosineSimilarity {
    public static function cosineSimilarity($vectorA, $vectorB) {
        $dotProduct = 0;
        $magnitudeA = 0;
        $magnitudeB = 0;

        foreach ($vectorA as $key => $valueA) {
            $dotProduct += $valueA * $vectorB[$key];
            $magnitudeA += pow($valueA, 2);
            $magnitudeB += pow($vectorB[$key], 2);
        }

        $magnitudeA = sqrt($magnitudeA);
        $magnitudeB = sqrt($magnitudeB);

        if ($magnitudeA == 0 || $magnitudeB == 0) {
            return 0.0;
        }

        return $dotProduct / ($magnitudeA * $magnitudeB);
    }
}
