-- hitung jumlah mhs yang ikut kelas 501590201
SELECT COUNT(nim) FROM datamartakm WHERE kelas = '501590201';

-- cari siapa saja yang dapat nilai B di kelas 459090221
SELECT * FROM datamartakm WHERE grade = 'B' AND kelas = '459090221'

-- siapa yang nilai totalnya paling tinggi di kelas 499090201
SELECT nim, nama, MAX(nilaitot) FROM datamartakm WHERE kelas = '499090201';
SELECT nim, nama, MAX(CAST(nilaitot AS UNSIGNED)) FROM datamartakm WHERE kelas = '499090201';
SELECT * FROM datamartakm WHERE kelas = '499090201' ORDER BY nilaitot DESC;

-- berapa SKS yang diambil oleh nim 201604028 pada semester 20181
SELECT nim, nama, SUM(`sksjumlah`) FROM datamartakm WHERE nim = '201604028' AND semester = '20181';

-- siapa saja yang tidak lulus di kelas 499090201
SELECT * FROM datamartakm WHERE grade IN ('D', 'E');

-- tampilkan nim, nama, semester, jumlah matkul dan jumlah total sks
SELECT nim, nama, semester, COUNT(kelas), SUM(sksjumlah) FROM datamartakm 
GROUP BY nim, semester

-- berapa rata" nilai total mahasiswa di kelas 499090201
SELECT ROUND(AVG(nilaitot),2) FROM datamartakm WHERE kelas = '499090201'

-- hitung IP Semester mahasiswa nim 201604028 di semester 20181
SELECT nim, nama, SUM(sksjumlah*nilai)/SUM(sksjumlah) FROM datamartakm
WHERE nim = 201604028 AND semester = '20181'
GROUP BY nim, semester
