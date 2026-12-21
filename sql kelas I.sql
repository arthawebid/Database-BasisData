/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - penjualanproduk
Download: https://tinyurl.com/database-i
*********************************************************************
Pembahasan:
1. Subquery
   Subquery merupakan DQL yang di tulis didalam tanda kurung dan berada 
   di dalam query lain. Subquery skalar menghasilkan tepat satu baris dan satu kolom
   (satu nilai) sehingga dapat dibandingkan dengan operator biasa seperti:
   sama dengan, lebih dari, kurang dari
   Contoh:
   1. Barang dengan harga diatas rata-rata
   2. Tampilkan Barang yang pernah terjual 4 unit dalam 1 nota
   3. Barang termahal/termurah
   4. Barang mahal dengan stok tipis(dibawah rata-rata)
   5. Barang yang belum/pernah direview
   6. Barang yang pernah dibeli member id 1
   7. Member yang pernah belum/pernah menulis review
   8. Rata-rata total belanja per Nota
   9. Nota diatas rata-rata
  10. Tampilkan data Kodebarang, Nama Barang,Jumlah Stok, Total Terjual dan 
      urutkan berdasarkan total terjual terbanyak

2. View
   view object basis data berupa query yang tersimpan
   
*/

-- 1. mencari rata-rata harga pada tabel stokbarang
SELECT AVG(hargajual) FROM stokbarang;

-- 1. mencari data barang yang diatas rata-rata
SELECT 
  namabarang, kodebarang, hargajual
FROM
  stokbarang
WHERE 
  hargajual > (SELECT AVG(hargajual) FROM stokbarang)
ORDER BY 
  hargajual DESC;

-- 2. mencari data barang yang terjual 4 unit dalam tabel detailpenjualan
SELECT kodebarang, kodepenjualan FROM detailpenjualan WHERE jumlahbeli = 4 ORDER BY kodebarang;

-- 2. mencari detail barang
SELECT
  kodebarang,
  namabarang,
  hargajual
FROM
  stokbarang
WHERE
  kodebarang IN (SELECT kodebarang FROM detailpenjualan WHERE jumlahbeli = 4);

-- 8. Mencari total belanja per nota diskon per nota dibagaikan
SELECT 
  kodepenjualan,
  SUM(jumlahbeli*hargajual) nTotal
FROM 
 detailpenjualan
GROUP BY
 kodepenjualan;
 
-- 8. meghitung rata-rata total nota penjualan
SELECT
  AVG(nTotal) rata2_total
FROM
 (SELECT 
  kodepenjualan,
  SUM(jumlahbeli*hargajual) nTotal
FROM 
 detailpenjualan
GROUP BY
 kodepenjualan) nt;
 
-- 10. mencari Total terjual tiap barang
SELECT kodebarang, SUM(jumlahbeli) FROM detailpenjualan GROUP BY kodebarang;

-- 10. tampilkan data
SELECT
  sb.kodebarang,
  sb.namabarang,
  (SELECT 
     SUM(dp.jumlahbeli) 
   FROM 
     detailpenjualan dp 
   WHERE
     dp.kodebarang=sb.kodebarang   
   ) Total_Terjual
FROM 
  stokbarang sb
ORDER BY 
  Total_Terjual DESC;

-- view
CREATE VIEW Stoklebihdari20 AS
SELECT 
  kodebarang, namabarang, hargabeli, hargajual, stok 
FROM stokbarang
WHERE
  stok > 20;
  