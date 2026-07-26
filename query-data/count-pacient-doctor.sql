SELECT d.kd_dokter, d.nm_dokter, COUNT(pp.no_rekam_medis) AS jumlah_pasien
FROM dokter d
    LEFT JOIN periksa_pasien pp ON d.kd_dokter = pp.kd_dokter
GROUP BY
    d.kd_dokter,
    d.nm_dokter;