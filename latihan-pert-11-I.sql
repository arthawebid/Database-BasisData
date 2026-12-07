/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - penjualanproduk
Download: https://tinyurl.com/database-i
*********************************************************************
*/

SELECT 
  UPPER(namabarang) produk_cap,
  LOWER(namabarang) produk_low,
  CONCAT('[',kodebarang,'] ',namabarang) produk_label,
  LENGTH(namabarang) jkar
FROM 
  stokbarang;
  
SELECT
  kodebarang,
  namabarang,
  stok,
  hargabeli,
  hargajual,
  ROUND(hargajual-hargabeli) proyeksi
FROM
  stokbarang;

SELECT
  kodepenjualan,
  tanggalpenjualan,
  YEAR(tanggalpenjualan) thn,
  MONTH(tanggalpenjualan) bln,
  DAY(tanggalpenjualan) hr,
  HOUR(tanggalpenjualan) jam,
  MINUTE(tanggalpenjualan) menit,
  SECOND(tanggalpenjualan) detik,
  DATEDIFF(NOW(),tanggalpenjualan) selisih_hari,
  DATE_FORMAT(tanggalpenjualan, '%d %M %Y') tgl_laporan   
FROM
  penjualan
LIMIT 5;

SELECT
  SUM(stok),
  COUNT(kodebarang),
  MIN(stok),
  MAX(stok),
  AVG(stok)
FROM
  stokbarang;  

-- Percabangan
SELECT
  kodebarang,
  namabarang,
  stok,
  CASE
   WHEN stok < 30 THEN 'Segera Re Stok'
   ELSE 'Stok Aman'   
  END AS Status_Stok,
  IF(stok<30,'Restok','Aman') stt_if
FROM
  stokbarang;
-- Latihan
--  1. Gunakan tabel selain stokbarang, latih penggunaan fungsi UPPER, LOWER, CONCAT
--     dan length
--  2. Hitung nilai penjualan untuk tiap invoice (kodepenjualan)
--  3. Hitung nilai penjualan yang dilakukan tiap kasir dan buat rangking dari tertinggi
--  4. Hitung total seluruh transaksi belanja dari member Fitri Handayani
--  5. 

 
     
