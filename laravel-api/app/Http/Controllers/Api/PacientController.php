<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Database\Query\Builder;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Throwable;

class PacientController extends Controller
{
    /**
     * Display a listing of patients with optional filters.
     *
     * @queryParam start_date string Filter by start registration date. Example: 2024-01-01
     * @queryParam end_date string Filter by end registration date. Example: 2024-12-31
     * @queryParam patient_name string Filter by patient name (partial match). Example: John
     * @queryParam doctor_name string Filter by doctor name (partial match). Example: Smith
     * @queryParam per_page int Number of results per page (default: 15). Example: 10
     */
    public function index(Request $request): JsonResponse
    {
        $request->validate([
            'start_date'   => ['nullable', 'date'],
            'end_date'     => ['nullable', 'date', 'after_or_equal:start_date'],
            'patient_name' => ['nullable', 'string', 'max:100'],
            'doctor_name'  => ['nullable', 'string', 'max:100'],
            'per_page'     => ['nullable', 'integer', 'min:1', 'max:100'],
        ]);

        try {
            $query = $this->buildQuery();

            if ($request->filled('start_date') && $request->filled('end_date')) {
                $query->whereBetween('r.tgl_registrasi', [
                    $request->start_date,
                    $request->end_date,
                ]);
            }

            if ($request->filled('patient_name')) {
                $query->where('p.nama_pasien', 'like', '%' . $request->patient_name . '%');
            }

            if ($request->filled('doctor_name')) {
                $query->where('d.nm_dokter', 'like', '%' . $request->doctor_name . '%');
            }

            $perPage = $request->integer('per_page', 15);
            $data    = $query->paginate($perPage);

            return response()->json([
                'success' => true,
                'message' => 'Data pasien berhasil diambil.',
                'data'    => $data->items(),
                'meta'    => [
                    'current_page' => $data->currentPage(),
                    'per_page'     => $data->perPage(),
                    'total'        => $data->total(),
                    'last_page'    => $data->lastPage(),
                ],
            ], 200);
        } catch (Throwable $e) {
            return response()->json([
                'success' => false,
                'message' => 'Terjadi kesalahan pada server.',
                'error'   => config('app.debug') ? $e->getMessage() : null,
            ], 500);
        }
    }

    /**
     * Build the base query for patient data.
     */
    private function buildQuery(): Builder
    {
        return DB::table('registrasi_pasien as r')
            ->join('pasien as p', 'r.no_rekam_medis', '=', 'p.no_rekam_medis')
            ->join('poli as pl', 'r.id_poli_tujuan', '=', 'pl.id_poli')
            ->join('periksa_pasien as pp', 'r.no_rekam_medis', '=', 'pp.no_rekam_medis')
            ->join('dokter as d', 'pp.kd_dokter', '=', 'd.kd_dokter')
            ->select(
                'r.tgl_registrasi',
                'r.no_registrasi',
                'p.no_rekam_medis',
                'p.nama_pasien',
                'p.NIK',
                'pl.nm_poli as poli_tujuan',
                'd.nm_dokter as dokter_pemeriksa',
                'pp.ket_diagnosa',
            );
    }
}
