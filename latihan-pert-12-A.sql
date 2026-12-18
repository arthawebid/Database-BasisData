/*
SQLyog Ultimate v12.5.1 (64 bit)
MySQL - 10.4.27-MariaDB : Database - mentari
*********************************************************************
Download: https://tinyurl.com/Database-A
1. Pengenalan Perintah aggregate function (count, sum, avg,
   max,min)
2. Pengenalan perintah group by
3. Pengenalan perintah having
*/

SELECT
 COUNT(*) JML_DATA,
 SUM(stok) JML_STOK,
 AVG(stok) STOK_RATA,
 MIN(stok) STOK_MIN,
 MAX(stok) STOK_MAX
FROM
  stokbarang;

SELECT
  jenis,
  SUM(stok) jSTOK,
  SUM(hargabarang*stok) nSTOK
FROM 
  stokbarang
GROUP BY
  jenis
HAVING 
  SUM(hargabarang*stok) > 40000000
ORDER BY
  nSTOK DESC;
  
  
SELECT
  IND.idinvoice, tgl, jam, kasir,
  SUM(qty*hargabarang-IND.diskon)-INV.diskon nINV
FROM 
  invoicedatail IND
    INNER JOIN stokbarang SB ON IND.idbarang=SB.idbarang
    INNER JOIN invoices INV ON  IND.idinvoice=INV.idinvoice
GROUP BY
  idinvoice;
