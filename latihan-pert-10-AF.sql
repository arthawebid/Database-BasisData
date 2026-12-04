/*
Di toko mentari, tabel transjuals mencatat no invoice, siapa pembeli, 
kapan transaksi terjadi dan siapa kasirnya, 
sedangkan tabel transjualdetails mencatat produk apa saja yang terjual beserta
jumlahnya, serta apakah ada diskon dari penjualan item tersebut
jika Aplikasi kasir ingin mencetak invoice tersebut dengan menampilkan
Invoice #???   [kasir]
[tgl][jam] [idmember] 
[list produk]

maka kedua tabel harus di gabungkan
INNER JOIN
prinsipnya:
 mengambil data yang saling berkecocokan nilai kunci dalam relasi
 dari 2 tabel atau lebih
 
OUTER JOIN 
 LEFT JOIN / RIGHT JOIN

*/
SELECT
  TJ.kodepenjualan, TJ.kasir, TJ.tgl, TJ.jam, TJ.kodemember,
  TD.kodeproduk, PD.namaproduk, TD.qty, TD.diskon, PD.hargajual, 
  PD.hargajual*TD.qty sTotal1,
  PD.hargajual*TD.qty-TD.diskon/100*PD.hargajual sTotal2
FROM
  transjualdetails TD 
    INNER JOIN transjuals TJ
      ON TJ.kodepenjualan = TD.kodepenjualan
    INNER JOIN produk PD
      ON TD.kodeproduk=PD.kodeproduk
WHERE
  TJ.kodepenjualan='00001'
ORDER BY 
  TJ.kodepenjualan;
   
    
/*
Manager ingin tahu produk apa saja yang belum memiliki foto, 
Member yang belum pernah melakukan transaksi,
Produk apa saja yang belum laku terjual
*/
SELECT
  PD.kodeproduk, PP.namaphoto
FROM
  produk AS PD
    LEFT JOIN photoproduk AS PP
       ON PD.kodeproduk = PP.kodeproduk;
       
       
SELECT
  M.nama, TJ.tgl
FROM
  transjuals TJ
    RIGHT JOIN member M
      ON M.kodemember = TJ.kodemember
ORDER BY 
  M.kodemember;
  
SELECT
 PD.namaproduk, TD.kodetransjualdetail
FROM 
  produk PD
    LEFT JOIN transjualdetails TD
      ON PD.kodeproduk=TD.kodeproduk;
 

 --  1. Pelanggan bernama ketut meminta rincian barang 
 --     yang pernah dia beli 
 --  2. Untuk keperluan analisa pasar, bagian penjualan meminta data
 --     penjualan produk kategori sepatu dan baju
 --  3. Supervisor toko ingin menghitung nilai kotor setiap 
 --     transaksi yang di tangani oleh kasir Wayan
 --  4. Bagian gudang ingin mengetahui transaksi mana saja yang 
 --     membeli suatu barang dalam jumlah 3 unit atau lebih sekaligus
 --  5. Manager operasinal meminta rincian produk apa saja yang laku 
 --     terjual sejak tgl 1 Oktober 2026 hingga 15 Oktober 2026
 
 
