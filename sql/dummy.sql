INSERT INTO
    pasien (
        no_rekam_medis,
        nama_pasien,
        NIK
    )
VALUES (1, 'iwan', '123892222');

INSERT INTO poli (id_poli, nm_poli) VALUES (1, 'poli gigi');

INSERT INTO
    registrasi_pasien (
        no_registrasi,
        no_rekam_medis,
        id_poli_tujuan,
        tgl_registrasi
    )
VALUES ('001', 1, 1, '2023-01-06');

INSERT INTO
    dokter (kd_dokter, nm_dokter, id_poli)
VALUES ('D001', 'angga', 1);

INSERT INTO
    periksa_pasien (
        no_rekam_medis,
        kd_dokter,
        ket_diagnosa
    )
VALUES (1, 'D001', 'batuk');