<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

class Car extends Model
{
    protected $fillable = [
        "name"
    ];

    public function ratings()
    {
        return $this->hasMany(Rating::class);
    }

    public function comments()
    {
        return $this->hasMany(Comment::class);
    }

    // public function vectorRepresentation() {
    //     // Misalnya, dapatkan rating dari preferensi pengguna terhadap item ini
    //     $userPreferences = $this->ratings()->pluck('rating', 'user_id')->toArray();

    //     // Item lain yang memiliki preferensi dari user yang sama akan memiliki dimensi yang sama dalam vektor
    //     // Misalnya, dapatkan rating dari preferensi pengguna untuk item-item lain
    //     $vector = [];
    //     foreach (Rating::where('car_id', '!=', $this->id)->get() as $preference) {
    //         $vector[$preference->user_id] = $preference->rating;
    //     }
    //     // Return vektor representasi
    //     return $vector;
    // }
}
