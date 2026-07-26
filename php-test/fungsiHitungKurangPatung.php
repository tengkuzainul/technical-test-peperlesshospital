<?php

function hitungKekuranganPatung($patungTersedia)
{
    // 1. Cari nilai terkecil dan terbesar
    $min = min($patungTersedia);
    $max = max($patungTersedia);

    // 2. Buat array urutan yang seharusnya (dari min sampai max)
    $urutanLengkap = range($min, $max);

    // 3. Cari patung yang hilang dengan membandingkan urutan lengkap vs patung tersedia
    $patungDiperlukan = array_diff($urutanLengkap, $patungTersedia);

    // 4. Hitung jumlah patung yang hilang
    $jumlahDiperlukan = count($patungDiperlukan);

    // Tampilkan hasil sesuai format soal
    echo "Patung tersedia = [" . implode(",", $patungTersedia) . "]\n";
    echo "Jumlah patung di perlukan = " . $jumlahDiperlukan . "\n";
    if ($jumlahDiperlukan > 0) {
        echo "Patung dengan tinggi = " . implode(",", $patungDiperlukan) . " di perlukan\n";
    } else {
        echo "Tidak ada patung tambahan yang diperlukan\n";
    }
    echo "---------------------------\n";
}

// === Pengujian Soal 1 ===
hitungKekuranganPatung([6, 2, 3, 8]); // Contoh 1
hitungKekuranganPatung([0, 3, 5]);    // Contoh 2