<?php

namespace App\Http\Controllers;

class GameController extends Controller
{
    /**
     * The Coach Vehicle — papan permainan coaching NLP untuk fasilitator.
     *
     * Halaman dikembalikan sebagai Blade mandiri (bukan Inertia) karena seluruh
     * state sesi hidup di browser (localStorage) dan tidak ada data server.
     */
    public function coachVehicle()
    {
        return view('games.coach-vehicle');
    }
}
