/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - penjualanproduk
Download: https://tinyurl.com/database-i
*********************************************************************
*/

-- Fungsi AGREGAT 
SELECT
 COUNT(*) JML_BARIS,
 COUNT(DISTINCT kodepenjualan) JML_NOTA,
 SUM(jumlahbeli) TOTAL_UNIT,
 SUM(jumlahbeli*hargajual) OMZET,
 AVG(hargajual) RATA_HARGA,
 MIN(hargajual) TERMURAH,
 MAX(hargajual) TERMAHAL
FROM
 detailpenjualan;
 
-- GROUP BY & HAVING
SELECT
  DP.kodebarang, SB.namabarang,
  SUM(DP.jumlahbeli) JML_UNIT,
  SUM(DP.jumlahbeli*DP.hargajual) OMZET
FROM
  detailpenjualan DP
    INNER JOIN stokbarang SB ON DP.kodebarang=SB.kodebarang22
GROUP BY
  kodebarang
HAVING 
  OMZET > 10000000
ORDER BY
  OMZET DESC;
  
--
-- Tampilkan nota dengan total belanja di atas Rp. 1.500.000
-- Barang apa yang terjual kurang dari 30 Unit, dan apakah barang tersebut layak di pertahankan?

SELECT
  kodepenjualan,
  SUM(jumlahbeli*hargajual) nNota
FROM
  detailpenjualan
GROUP BY
  kodepenjualan
HAVING 
  nNota > 1500000;
 