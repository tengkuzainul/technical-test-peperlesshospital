<?php
function perkalianBerdekatanTerbesar($inputArray)
{
    // Pastikan array memiliki setidaknya 2 elemen
    if (count($inputArray) < 2) {
        return 0;
    }

    // Set nilai maksimal awal dari perkalian index ke-0 dan index ke-1
    $maxResult = $inputArray[0] * $inputArray[1];

    // Lakukan perulangan mulai dari index ke-1 hingga sebelum elemen terakhir
    for ($i = 1; $i < count($inputArray) - 1; $i++) {
        // Kalikan elemen saat ini dengan elemen di sebelahnya
        $currentResult = $inputArray[$i] * $inputArray[$i + 1];

        // Jika hasil saat ini lebih besar dari nilai maksimal, perbarui nilai maksimal
        if ($currentResult > $maxResult) {
            $maxResult = $currentResult;
        }
    }

    // Tampilkan hasil sesuai format soal
    echo "Inputan Array = [" . implode(", ", $inputArray) . "]\n";
    echo "Hasil = " . $maxResult . "\n";
    echo "---------------------------\n";
}

// === Pengujian Soal 2 ===
perkalianBerdekatanTerbesar([3, 6, -2, -5, 7, 3]); // Contoh 1
perkalianBerdekatanTerbesar([5, 1, 2, 3, 1, 4]); // Contoh 2
perkalianBerdekatanTerbesar([-1, -2]); // Contoh 3
