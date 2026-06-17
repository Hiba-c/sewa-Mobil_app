// Mengimpor material design dari Flutter untuk menggunakan komponen UI standar
import 'package:flutter/material.dart';
// Mengimpor halaman WelcomePage untuk tujuan navigasi saat pengguna log out
import '../welcome/welcome_page.dart';

// Membuat class ProfilPage sebagai StatelessWidget karena halaman ini 
// hanya menampilkan data statis dan tidak memiliki state yang berubah-ubah di dalam layarnya sendiri
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah kerangka dasar halaman aplikasi (menyediakan AppBar, Body, dll)
    return Scaffold(
      // Memberikan warna latar belakang sedikit abu-abu agar efek bayangan (shadow) pada Container putih nantinya bisa terlihat jelas
      backgroundColor: Colors.grey[100],
      
      // AppBar adalah bagian atas layar (header)
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        title: const Text(
          'Profil Pengguna',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 0, // Menghilangkan bayangan bawaan dari AppBar agar terlihat menyatu atau datar
      ),
      
      // SingleChildScrollView membungkus seluruh isi halaman agar bisa digulir (scroll) 
      // ke bawah jika kontennya melebihi tinggi layar HP
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- CONTAINER ATAS: Foto Profil ---
            // Container ini berfungsi sebagai kartu (card) putih pertama yang berisi foto, nama, dan ID
            Container(
              padding: const EdgeInsets.all(16), // Jarak ke dalam (antara isi dengan tepi kotak)
              margin: const EdgeInsets.all(16), // Jarak ke luar (antara tepi kotak dengan widget lain/tepi layar)
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12), // Membuat sudut kotak menjadi melengkung
                // Membuat efek bayangan hitam transparan di bawah kotak
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              // Row digunakan untuk menyusun elemen secara horizontal (kiri ke kanan)
              child: Row(
                children: [
                  // Container ini adalah lingkaran untuk background foto profil / ikon person
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.blue[100],
                      shape: BoxShape.circle, // Membuat bentuknya bulat sempurna
                    ),
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Colors.blue[900],
                    ),
                  ),
                  const SizedBox(width: 16), // Memberikan jarak kosong horizontal antara foto profil dan teks nama
                  
                  // Expanded memastikan bagian teks (Nama & ID) mengambil seluruh SISA ruang kosong di sebelah kanan.
                  // Ini penting agar teks tidak 'overflow' (melewati batas layar) jika teksnya terlalu panjang
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, // Menyusun teks rata kiri
                      children: [
                        const Text(
                          'Hiba',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold, // Membuat teks nama menjadi tebal
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4), // Jarak vertikal kecil antara Nama dan ID
                        Text(
                          'ID Pengguna: SM-202604',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600], // Warna abu-abu agar terlihat sebagai teks sekunder
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // --- CONTAINER UTAMA: Kelompok Menu Pengaturan (Ubah Profil hingga Kebijakan Privasi) ---
            // Container ini mengelompokkan beberapa menu menjadi satu kesatuan visual (satu kartu putih)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Memanggil fungsi buatan (_buildProfileTile) agar tidak perlu menulis kode panjang berulang-ulang
                  _buildProfileTile(
                    icon: Icons.edit_outlined,
                    title: 'Ubah Profil',
                    onTap: () {}, // Fungsi yang akan dijalankan saat menu ditekan (saat ini masih kosong)
                  ),
                  // Divider membuat garis lurus horizontal pembatas antar menu
                  const Divider(
                    height: 1, // Tinggi area garis
                    indent: 16, // Jarak kosong dari sisi kiri sebelum garis mulai
                    endIndent: 16, // Jarak kosong dari sisi kanan setelah garis selesai
                    color: Colors.black12,
                  ),
                  _buildProfileTile(
                    icon: Icons.history,
                    title: 'Riwayat Sewa Mobil',
                    onTap: () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Colors.black12,
                  ),
                  _buildProfileTile(
                    icon: Icons.payment_outlined,
                    title: 'Metode Pembayaran',
                    onTap: () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Colors.black12,
                  ),
                  _buildProfileTile(
                    icon: Icons.help_outline,
                    title: 'Pusat Bantuan',
                    onTap: () {},
                  ),
                  const Divider(
                    height: 1,
                    indent: 16,
                    endIndent: 16,
                    color: Colors.black12,
                  ),
                  _buildProfileTile(
                    icon: Icons.privacy_tip_outlined,
                    title: 'Kebijakan Privasi',
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16), // Jarak antara menu utama dengan tombol log out di bawahnya

            // --- CONTAINER TERPISAH: Khusus Tombol Keluar Akun ---
            // Sengaja dipisah dari grup menu di atas untuk memberi kesan visual bahwa ini adalah aksi destruktif (keluar)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: _buildProfileTile(
                icon: Icons.logout,
                title: 'Keluar Akun',
                iconColor: Colors.red, // Ikon diberi warna merah
                textColor: Colors.red, // Teks diberi warna merah sebagai peringatan
                onTap: () {
                  // Saat diklik, lakukan navigasi pushAndRemoveUntil.
                  // Ini akan melempar user ke halaman WelcomePage SEKALIGUS menghapus semua tumpukan halaman sebelumnya.
                  // Tujuannya agar saat user sudah log out, mereka tidak bisa menekan tombol "Back" (kembali) di HP 
                  // untuk masuk lagi ke halaman profil tanpa login.
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WelcomePage(),
                    ),
                    (route) => false, // return false berarti "hapus semua rute sebelumnya"
                  );
                },
              ),
            ),
            const SizedBox(height: 24), // Ruang kosong tambahan di bagian paling bawah agar tidak menempel ke batas bawah layar saat di-scroll
          ],
        ),
      ),
    );
  }

  // --- FUNGSI BANTUAN (HELPER) ---
  // Fungsi ini dibuat (custom) untuk menghemat jumlah kode. Daripada menulis struktur ListTile berulang kali 
  // untuk setiap menu, kita cukup memanggil fungsi ini dengan parameter yang berbeda-beda.
  Widget _buildProfileTile({
    required IconData icon,        // Parameter wajib: Ikon yang ditampilkan di sebelah kiri
    required String title,         // Parameter wajib: Teks nama menu
    required VoidCallback onTap,   // Parameter wajib: Aksi yang terjadi saat menu ditekan
    Color iconColor = Colors.black87, // Parameter opsional: Warna ikon (default hitam)
    Color textColor = Colors.black87, // Parameter opsional: Warna teks (default hitam)
  }) {
    // ListTile adalah widget bawaan Flutter yang sangat cocok untuk membuat barisan menu 
    // karena sudah memiliki tempat khusus untuk ikon kiri (leading), teks (title), dan ikon kanan (trailing)
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2), // Mengatur spasi di dalam ListTile
      leading: Icon(icon, color: iconColor), // Bagian paling kiri: Ikon menu
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.w500, color: textColor), // Teks menu
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey), // Bagian paling kanan: Menampilkan ikon panah ke kanan
      onTap: onTap, // Menjalankan fungsi klik yang dikirimkan melalui parameter
    );
  }
}