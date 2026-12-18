/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - tokoabc
Download SQL Script: https://tinyurl.com/basisdata-AF
*********************************************************************
Materi Pembelajaran:
1. Pengenalan Perintah aggregate function (count, sum, avg,
   max,min)
2. Pengenalan perintah group by
3. Pengenalan perintah having
*/
SELECT
 COUNT(*) JML_DATA,
 SUM(qty) Unit_terjual,
 AVG(qty) Rerata,
 MIN(qty) Unit_terendah,
 MAX(qty) Unit_tertinggi
FROM 
 transjualdetails;
 
SELECT
  MIN(tgl_exp),
  MAX(tgl_exp)
FROM
  produk;

SELECT
  jenisproduk,
  SUM(stok) JML_STOK
FROM
  produk
GROUP BY
  jenisproduk
ORDER BY
  JML_STOK DESC;
  

SELECT
 nama,
 alamat
FROM
 member
WHERE
 alamat LIKE '%Denpasar';
 
SELECT DISTINCT
 SUBSTRING_INDEX(alamat,',',-1) KOTA 
FROM
  member;
  
SELECT
 TRIM(SUBSTRING_INDEX(alamat,',',-1)) KOTA,
 COUNT(TRIM(SUBSTRING_INDEX(alamat,',',-1))) JML 
FROM
  member
GROUP BY
  KOTA;
  

SELECT
  jenisproduk,
  SUM(hargajual*stok) nilaiSTOK
FROM
  produk
WHERE
  tgl_exp > '2026-05-05'
GROUP BY
  jenisproduk;

