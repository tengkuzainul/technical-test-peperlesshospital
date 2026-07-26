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

-- 1. Data Dummy Tabel Poli
INSERT INTO
    poli (id_poli, nm_poli)
VALUES (2, 'poli umum'),
    (3, 'poli anak'),
    (4, 'poli mata'),
    (5, 'poli tht'),
    (6, 'poli penyakit dalam');

-- 2. Data Dummy Tabel Dokter
INSERT INTO
    dokter (kd_dokter, nm_dokter, id_poli)
VALUES ('D002', 'budi', 2),
    ('D003', 'citra', 3),
    ('D004', 'deni', 4),
    ('D005', 'eka', 5),
    ('D006', 'fahmi', 6);

-- 3. Data Dummy Tabel Pasien
INSERT INTO
    pasien (
        no_rekam_medis,
        nama_pasien,
        NIK
    )
VALUES (2, 'bambang', '123892223'),
    (3, 'siti', '123892224'),
    (4, 'rudi', '123892225'),
    (5, 'dewi', '123892226'),
    (6, 'agus', '123892227');

-- 4. Data Dummy Tabel Registrasi Pasien
INSERT INTO
    registrasi_pasien (
        no_registrasi,
        no_rekam_medis,
        id_poli_tujuan,
        tgl_registrasi
    )
VALUES ('002', 2, 2, '2023-02-10'),
    ('003', 3, 3, '2023-03-15'),
    ('004', 4, 4, '2023-04-20'),
    ('005', 5, 5, '2023-05-25'),
    ('006', 6, 6, '2023-06-30');

-- 5. Data Dummy Tabel Periksa Pasien
INSERT INTO
    periksa_pasien (
        no_rekam_medis,
        kd_dokter,
        ket_diagnosa
    )
VALUES (2, 'D002', 'demam dan flu'),
    (3, 'D003', 'imunisasi rutin'),
    (
        4,
        'D004',
        'iritasi mata ringan'
    ),
    (
        5,
        'D005',
        'radang tenggorokan'
    ),
    (6, 'D006', 'asam lambung');