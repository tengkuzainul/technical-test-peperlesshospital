/**
 * Fungsi untuk menentukan abad berdasarkan input tahun
 * @param {number} tahun - Nilai tahun
 * @returns {number} Hasil abad
 */
function tentukanAbad(tahun) {
    // Membagi tahun dengan 100 dan membulatkannya ke atas
    return Math.ceil(tahun / 100);
}

// === Pengujian (Test Case) ===

// Contoh 1
let tahun1 = 1905;
console.log(`Nilai tahun = ${tahun1}`);
console.log(`Hasil abad  = ${tentukanAbad(tahun1)}`);

console.log('-------------------');

// Contoh 2
let tahun2 = 1700;
console.log(`Nilai_tahun = ${tahun2}`);
console.log(`Return_abad = ${tentukanAbad(tahun2)}`);
// Output yang diharapkan: 17