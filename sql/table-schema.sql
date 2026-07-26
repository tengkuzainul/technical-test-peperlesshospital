-- Tabel Pasien
CREATE TABLE pasien (
    no_rekam_medis DOUBLE PRIMARY KEY,
    nama_pasien VARCHAR(255),
    NIK VARCHAR(17)
);

-- Tabel Poli
CREATE TABLE poli (
    id_poli INT PRIMARY KEY,
    nm_poli VARCHAR(255)
);

-- Tabel Registrasi Pasien
CREATE TABLE registrasi_pasien (
    no_registrasi VARCHAR(3) PRIMARY KEY,
    no_rekam_medis DOUBLE,
    id_poli_tujuan INT,
    tgl_registrasi DATE,
    FOREIGN KEY (no_rekam_medis) REFERENCES pasien (no_rekam_medis),
    FOREIGN KEY (id_poli_tujuan) REFERENCES poli (id_poli)
);

-- Tabel Dokter
CREATE TABLE dokter (
    kd_dokter VARCHAR(4) PRIMARY KEY,
    nm_dokter VARCHAR(255),
    id_poli INT,
    FOREIGN KEY (id_poli) REFERENCES poli (id_poli)
);

-- Tabel Periksa Pasien
CREATE TABLE periksa_pasien (
    id_periksa INT AUTO_INCREMENT PRIMARY KEY,
    no_rekam_medis DOUBLE,
    kd_dokter VARCHAR(4),
    ket_diagnosa TEXT,
    FOREIGN KEY (no_rekam_medis) REFERENCES pasien (no_rekam_medis),
    FOREIGN KEY (kd_dokter) REFERENCES dokter (kd_dokter)
);