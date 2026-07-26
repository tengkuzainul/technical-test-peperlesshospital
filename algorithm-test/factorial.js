/**
 * Fungsi untuk menghitung nilai faktorial
 * @param {number} n - Angka yang akan dihitung faktorialnya
 * @returns {number} Hasil faktorial
 */
function hitungFactorial(n) {
    // Base case: faktorial dari 0 atau 1 adalah 1
    if (n === 0 || n === 1) {
        return 1;
    }

    // Recursive case: n * (n-1)!
    return n * hitungFactorial(n - 1);
}

// === Pengujian (Test Case) ===
let N = 3;
console.log(`Nilai N         = ${N}`);
console.log(`Hasil Factorial = ${hitungFactorial(N)}`);