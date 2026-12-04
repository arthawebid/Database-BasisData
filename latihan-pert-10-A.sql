-- Join, Inner Join, 

SELECT 
  INV.idinvoice, INV.kasir, INV.penerima,
  IND.idbarang, IND.qty, IND.diskon, SB.namabarang, SB.hargabarang,
  SB.hargabarang*IND.qty - IND.diskon sTotal
FROM
  invoicedatail IND
    INNER JOIN invoices INV
      ON INV.idinvoice = IND.idinvoice
    INNER JOIN stokbarang SB
      ON IND.idbarang = SB.idbarang
ORDER BY
   INV.idinvoice;


-- Outer Join -> left Join  / left outer join
--            -> Right Join / right outer join

SELECT
  SB.idbarang, IND.iddetail
FROM
  stokbarang SB
    LEFT JOIN invoicedatail IND
      ON IND.idbarang = SB.idbarang;
      
--  1. Tolong cetak laporan penjualan periode Oktober 2026
--  2. Cek seluruh barang di gudang, barang mana saja yang belum pernah 
--     laku sama sekali
--  3. Cetak ulang struk belanja dimana penerimanya bernama Sari Dewi
--  4. Untuk analisa penjualan, supervisor toko meminta
--     data penjualan kategori sepatu dan baju
--  5. Bagian Pengiriman menyoiapkan jadwal pengiriman, agar tidak 
--     salah kirim, bantulah memberikan data yang tepat
--  6. Bagian gudang memantau stok dan membuat rencana pengadaan
--     siapkan data produk apa saja yang penjualannya dalam 1 invoice
--     jumlah pembeliannya lebih dari 3
--  7. Manager toko ingin mendapatkan informasi produk apa saja yang laku 
--     di jam 09:00 hingga 11:00
--  8. Team penjualan memantau seluruh barang yang harganya kurang dari 100.000
--  9. Bagian Akuntansi ingin melihat seluruh baris rincian penjualan
-- 10. Pimpinan toko meminta data total penjualan ke wilayah Gianyar