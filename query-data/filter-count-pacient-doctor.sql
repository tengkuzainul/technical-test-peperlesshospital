SELECT d.kd_dokter, d.nm_dokter, COUNT(pp.no_rekam_medis) AS jumlah_pasien
FROM
    dokter d
    LEFT JOIN periksa_pasien pp ON d.kd_dokter = pp.kd_dokter
    LEFT JOIN registrasi_pasien rp ON pp.no_rekam_medis = rp.no_rekam_medis
WHERE (
        rp.tgl_registrasi BETWEEN '2023-01-01' AND '2023-12-31'
        OR rp.tgl_registrasi IS NULL
    )
    AND d.nm_dokter LIKE '%angga%'
GROUP BY
    d.kd_dokter,
    d.nm_dokter;