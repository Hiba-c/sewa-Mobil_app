import 'package:flutter/material.dart'; // Mengimpor pustaka utama antarmuka Flutter
import '../beranda/mobil_list.dart'; // Mengimpor data dummy (mobilList) dari file eksternal

// Membuat kelas halaman sebagai StatefulWidget agar halamannya bisa merespons perubahan data secara langsung (real-time)
class PesananPage extends StatefulWidget {
  const PesananPage({super.key});

  @override
  State<PesananPage> createState() => _PesananPageState();
}

class _PesananPageState extends State<PesananPage> {
  // Variabel list untuk menampung data barang yang dimasukkan ke keranjang
  List<Map<String, dynamic>> cartItems = [];

  @override
  void initState() {
    super
        .initState(); // Fungsi bawaan yang berjalan otomatis 1 kali saat halaman baru pertama dibuka
    // Looping untuk memuat maksimal 3 data mobil pertama dari mobilList
    for (int i = 0; i < 3; i++) {
      if (i < mobilList.length) {
        cartItems.add({
          "judul": mobilList[i]['judul'],
          "harga": mobilList[i]['harga'],
          "foto": mobilList[i]['foto'],
          "unit": 1, // Mengatur jumlah pesanan bawaan adalah 1 unit per barang
        });
      }
    }
  }

  // Fungsi mengubah format harga string (misal: "Rp 300.000") menjadi angka murni (300000) agar bisa dikalikan
  int _getPriceInt(String priceStr) {
    String cleanNum = priceStr.replaceAll("Rp", "").replaceAll(".", "").trim();
    return int.tryParse(cleanNum) ?? 0;
  }

  // Fungsi mengubah angka hasil perhitungan kembali menjadi teks mata uang (misal: 300000 menjadi "Rp 300.000")
  String _formatRupiah(int number) {
    String numStr = number.toString();
    String result = "";
    int count = 0;
    // Perulangan mundur untuk menyisipkan titik (.) setiap kelipatan 3 angka
    for (int i = numStr.length - 1; i >= 0; i--) {
      count++;
      result = numStr[i] + result;
      if (count % 3 == 0 && i != 0) {
        result = ".$result";
      }
    }
    return "Rp $result";
  }

  // Fungsi untuk menambah kuantitas barang saat tombol plus (+) ditekan
  void _tambahUnit(int index) {
    setState(() {
      // Memperbarui tampilan UI layar setelah data angka bertambah
      cartItems[index]['unit']++;
    });
  }

  // Fungsi untuk mengurangi kuantitas barang saat tombol minus (-) ditekan
  void _kurangiUnit(int index) {
    setState(() {
      if (cartItems[index]['unit'] > 1) {
        // Menjaga agar unit pesanan tidak kurang dari batas minimal (1)
        cartItems[index]['unit']--;
      }
    });
  }

  // Fungsi untuk membuang barang dari keranjang saat tombol hapus ditekan
  void _hapusBarang(int index) {
    setState(() {
      cartItems.removeAt(
        index,
      ); // Menghapus data spesifik dari list berdasarkan posisi urutannya
    });
  }

  // Fungsi khusus untuk menghitung subtotal (sebelum pajak)
  int _hitungSubTotal() {
    int subtotal = 0;
    // Mengalikan setiap harga dengan jumlah unitnya, kemudian ditambahkan ke subtotal
    for (var item in cartItems) {
      int harga = _getPriceInt(item['harga']);
      subtotal += harga * (item['unit'] as int);
    }
    return subtotal;
  }

  @override
  Widget build(BuildContext context) {
    // --- MENGHITUNG MATEMATIKA KERANJANG DI SINI ---
    int subtotal = _hitungSubTotal(); // Eksekusi hitung subtotal harga asli
    int pajak = (subtotal * 0.12).toInt(); // Menghitung pajak 12%
    int grandTotal = subtotal + pajak; // Total akhir yang harus dibayar

    return Scaffold(
      backgroundColor: Colors
          .grey[100], // Membuat latar belakang sedikit abu-abu agar container putih terlihat menonjol
      appBar: AppBar(
        // Area palang atas aplikasi
        backgroundColor: Colors.blue[900],
        title: const Text(
          'Keranjang Pesanan',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0, // Mengilangkan bayangan hitam bawaan di bawah appbar
      ),
      body: Column(
        children: [
          // --- DAFTAR BARANG (LISTVIEW) ---
          Expanded(
            // Memaksa area daftar item mengisi/meregang ke sisa luas layar yang kosong
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: cartItems
                  .length, // Total baris keranjang akan sama dengan jumlah elemen data cartItems
              itemBuilder: (context, index) {
                var item = cartItems[index];
                int hargaSatuan = _getPriceInt(item['harga']);
                int totalHargaItem =
                    hargaSatuan *
                    (item['unit']
                        as int); // Total harga spesifik per jenis mobil dikali unitnya

                return Container(
                  // Membungkus tiap 1 barang dengan bentuk kotak
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        // Memberikan efek bayangan lembut jatuh ke bawah kontainer
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    // Menyusun tata letak barang secara horizontal kiri ke kanan
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex:
                            2, // Mengatur agar area kiri (Info Produk) memakan porsi rasio ukuran lebih besar (2 dari 3)
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              // Berfungsi agar sudut ujung gambar mobil bisa dibuat melengkung
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(
                                item['foto'],
                                width: 75,
                                height: 75,
                                fit: BoxFit
                                    .cover, // Gambar akan terpotong rapi memenuhi kotaknya
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                // Menata info dari atas ke bawah: Nama -> Harga Satuan -> Tombol Plus Minus
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['judul'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item['harga'],
                                    style: TextStyle(
                                      color: Colors.grey[600],
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    // Barisan tombol penyesuai kuantitas pesanan
                                    children: [
                                      InkWell(
                                        // Membuat ikon minus bisa merespons ketika diklik tap
                                        onTap: () => _kurangiUnit(index),
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.grey.shade300,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.remove,
                                            size: 16,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        // Angka unit yang posisinya diapit spasi (kiri-kanan) dari ikon
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                        ),
                                        child: Text(
                                          '${item['unit']}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        // Membuat ikon plus bisa diklik
                                        onTap: () => _tambahUnit(index),
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.blue,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              6,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.add,
                                            size: 16,
                                            color: Colors.blue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        flex:
                            1, // Mengatur area kanan (Hapus & Harga Unit) mendapat sisa rasio kecil layarnya (1 dari 3)
                        child: Column(
                          // Meratakan dari atas (Ikon Sampah) sampai ujung bawah (Harga Kalkulasi)
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () => _hapusBarang(
                                index,
                              ), // Memanggil fungsi menghapus ketika tempat sampah disentuh
                            ),
                            const SizedBox(height: 25),
                            Text(
                              // Nominal harga per item yang terus diperbarui seiring unit ditambahkan/dikurangkan
                              _formatRupiah(totalHargaItem),
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          // --- AREA BAWAH: RINCIAN HARGA & CHECKOUT ---
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                // Bayangan diset memiliki sumbu Y negatif agar bayangannya mengarah ke atas
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 10,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: SafeArea(
              // Merender agar aman tidak tumpang-tindih dengan navbar/home indicator sistem HP
              child: Column(
                mainAxisSize: MainAxisSize
                    .min, // Agar Container setinggi konten di dalamnya (tidak memanjang otomatis)
                children: [
                  // Baris Sub Total
                  Row(
                    // Spasi antar elemen dijauhkan menempel pinggir dengan MainAxisAlignment.spaceBetween
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Sub Total",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      Text(
                        // Mengoutput hasil kalkulasi subtotal murni
                        _formatRupiah(subtotal),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Baris Pajak 12%
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Pajak 12%",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                      Text(
                        // Mengoutput hasil kalkulasi pajak
                        _formatRupiah(pajak),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),

                  // Garis Pemisah Tipis
                  const Padding(
                    // Memberikan jarak atas dan bawah untuk garis horisontal tipis pemisah
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1, color: Colors.black12),
                  ),

                  // Baris Grand Total & Tombol Checkout
                  Row(
                    // Tata letak terakhir sisi kiri menampilkan total harga kumulatif, sisi kanan tombol konfirmasi
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Total Pembayaran",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            // Keseluruhan total harga ditambahkan pajak
                            _formatRupiah(grandTotal),
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              fontSize: 18,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        // Tombol biru solid
                        onPressed: () {
                          // Aksi checkout nantinya ditambahkan di sini
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[900],
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "Checkout",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
