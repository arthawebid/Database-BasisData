/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - penjualanproduk
Download: https://tinyurl.com/lat-per9-i
*********************************************************************
*/

-- 1. INNER JOIN
--    Mengambil baris data hanya jika nilai kunci (Primary Key & Foreign key) saling
--    cocok di kedua tabel.
SELECT idmember FROM penjualan;
SELECT idmember FROM member;

SELECT 
  p.kodepenjualan, p.tanggalpenjualan, m.nama NamaMember
FROM
  penjualan p
    INNER JOIN member m 
      ON p.idmember = m.idmember
ORDER BY
  p.kodepenjualan;
  
SELECT
  p.kodepenjualan, p.tanggalpenjualan, d.kodebarang
FROM
  penjualan p
    RIGHT JOIN detailpenjualan d
       ON d.kodepenjualan=p.kodepenjualan; 
     
SELECT
  m.idmember, m.nama, p.kodepenjualan 
FROM
  member m
    RIGHT JOIN penjualan p ON m.idmember = p.idmember;

      
-- 2. LEFT JOIN / LEFT OUTER JOIN
--    Menampilkan semua data dari tabel pertama (sebelah kiri) ditambahkan data yang
--    cocok dari tabel ke dua (sebelah kanan), dimana jika tidak memiliki pasangan dikanan
--    maka kolom tabel kanan akan di isi nilai NULL
-- 3. RIGHT JOIN / RIGHT OUTER JOIN
--    kenalikan dari LEFT JOIN
-- -------------------------------------------------------------------------
-- Latihan
-- 1. Tampilkan kodepenjualan, tgl dan namakasir untuk semua transaksi penjualan
-- 2. Tampilkan kodepenjualan, kodebarang, namabarang, jumlahbeli dan hargajual 
-- 3. Tampilkan daftar transaksi untuk member bernama Andi Pratama
-- 4. Tampilkan semua rincian barang pada penjualan P0014
-- 5. Tampilkan Nama kasir dan kodepenjualan yang ditangani
-- 6. Tampilkan data produk yang belum pernah laku dalam transaksi
-- 7. Tampilkan Member yang belum pernah membeli produk
-- 8. Tampilkan Total penjualan, jumlah produk dan nama member pada periode Januari
--    2026
-- 9. Hitung total keuntungan periode Januari 2026 
-- 10. Buat sebuah analisa penjualan Produk pada periode Januari - Pebruari 2026

