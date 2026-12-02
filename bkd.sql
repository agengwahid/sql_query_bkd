CREATE TABLE user ( 
    id INT PRIMARY KEY, 
    name VARCHAR(100) NOT NULL, 
    role VARCHAR(50) NOT NULL 
);

INSERT INTO user (id, name, role) 
VALUES ('1', 'ageng', 'operator');   

INSERT INTO user (id, name, role) 
VALUES ('2', 'ageng2', 'admin'); 

CREATE TABLE absensi (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    tanggal DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_absensi_user
        FOREIGN KEY (user_id) REFERENCES user(id)
        ON DELETE CASCADE
);

INSERT INTO absensi (user_id, tanggal, status) 
VALUES (1, '2024-03-18', 'Hadir');   

#soal nomor 1
SELECT * 
FROM user 
WHERE role = 'operator'; 

#soal nomor 2
SELECT
    u.id,
    u.name,
    u.role,
    COUNT(a.id) AS total_kehadiran
FROM user u
LEFT JOIN absensi a
    ON a.user_id = u.id
    AND a.status = 'Hadir'
GROUP BY u.id, u.name, u.role
ORDER BY u.id ASC;

#soal nomor 3
SELECT
    u.id,
    u.name,
    u.role
FROM user u
WHERE NOT EXISTS (
    SELECT 1
    FROM absensi a
    WHERE a.user_id = u.id
      AND a.status = 'Hadir'
);

#soal nomor 4
SELECT
    u.id AS user_id,
    u.name,
    u.role,
    COALESCE(SUM(CASE WHEN a.status = 'Hadir' THEN 1 ELSE 0 END), 0) AS jumlah_hadir,
    COALESCE(SUM(CASE WHEN a.status = 'Izin' THEN 1 ELSE 0 END), 0) AS jumlah_izin,
    COALESCE(SUM(CASE WHEN a.status = 'Tanpa Keterangan' THEN 1 ELSE 0 END), 0) AS jumlah_tanpa_keterangan
FROM user u
LEFT JOIN absensi a ON a.user_id = u.id
GROUP BY u.id, u.name, u.role
ORDER BY u.id ASC;