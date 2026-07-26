SELECT
    rp.tgl_registrasi,
    rp.no_registrasi,
    p.no_rekam_medis,
    p.nama_pasien,
    p.NIK,
    pl.nm_poli AS poli_tujuan,
    d.nm_dokter AS dokter_pemeriksa,
    pp.ket_diagnosa
FROM
    registrasi_pasien rp
    JOIN pasien p ON rp.no_rekam_medis = p.no_rekam_medis
    JOIN poli pl ON rp.id_poli_tujuan = pl.id_poli
    JOIN periksa_pasien pp ON p.no_rekam_medis = pp.no_rekam_medis
    JOIN dokter d ON pp.kd_dokter = d.kd_dokter
WHERE
    rp.tgl_registrasi BETWEEN '2023-01-01' AND '2023-12-31'
    AND p.nama_pasien LIKE '%iwan%'
    AND d.nm_dokter LIKE '%angga%';