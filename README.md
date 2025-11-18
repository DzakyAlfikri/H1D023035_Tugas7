# 💀 DEBT COLLECTOR APP 💀

> **Aplikasi Mobile untuk Manajemen Penagihan Utang dengan Flutter**

Sebuah aplikasi mobile yang dirancang khusus untuk debt collector dalam mengelola target penagihan dan blacklist dengan tema yang intimidatif dan profesional.

##  **FITUR UTAMA**

- **Login Sistem** - Autentikasi Boss Name & Kode Wilayah
- **Dashboard** - Tampilan total utang dari semua target
- **Target List** - Daftar orang yang memiliki utang
- **Blacklist** - Daftar orang yang diblacklist
- **Local Storage** - Penyimpanan data lokal dengan SharedPreferences
- **Dark Theme** - Tema gelap dengan warna merah intimidatif

## 📱 **SCREENSHOT**

### Login System
<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/login_screen.png" width="300" alt="Login Screen">

*Halaman login dengan tema dark dan input Boss Name & Kode Wilayah*

### Dashboard & Navigation
<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/dashboard_empty.png" width="300" alt="Dashboard Empty"> <img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/dashboard_with_data.png" width="300" alt="Dashboard With Data">

*Dashboard menampilkan total utang (kosong vs ada data) dengan auto-refresh*

<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/side_menu.png" width="300" alt="Side Menu">

*Navigation drawer dengan tema intimidatif dan info operator*

### Target List Management
<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/target_list_empty.png" width="300" alt="Target List Empty"> <img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/target_list_with_data.png" width="300" alt="Target List With Data">

*Target List kosong vs ada data dengan ExpansionTile*

<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/add_target_dialog.png" width="300" alt="Add Target Dialog">

*Dialog tambah target dengan validasi input*

### Blacklist System
<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/blacklist_empty.png" width="300" alt="Blacklist Empty"> <img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/blacklist_with_data.png" width="300" alt="Blacklist With Data">

*Blacklist kosong vs ada data*

<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/add_blacklist_dialog.png" width="300" alt="Add Blacklist Dialog">

*Dialog tambah ke blacklist dengan alasan*

### About Page
<img src="https://github.com/DzakyAlfikri/H1D023035_TUGAS6/blob/main/screenshots/about_page.png" width="300" alt="About Page">

*Halaman about dengan informasi aplikasi lengkap*

##  **STRUKTUR KODE**

| File | Deskripsi | Fungsi Utama |
|------|-----------|--------------|
| **main.dart** | Entry point aplikasi | Setup routing dan tema |
| **login_page.dart** | Halaman login | Validasi kredensial JACK/BOBOTSHARE |
| **home_page.dart** | Dashboard utama | Menampilkan total utang dari semua target |
| **target_list.dart** | Manajemen target | CRUD daftar orang berutang |
| **blacklist.dart** | Manajemen blacklist | CRUD daftar orang terblokir |
| **sidemenu.dart** | Navigation drawer | Menu navigasi dengan tema dark |
| **about_page.dart** | Info aplikasi | Informasi lengkap aplikasi |

##  **FITUR DETAIL**

### Login System
- Validasi kredensial khusus (JACK/BOBOTSHARE)
- Session management dengan SharedPreferences
- Auto-redirect ke dashboard setelah login sukses

### Dashboard (Home)
- Kalkulasi otomatis total utang dari Target List
- Refresh otomatis saat kembali dari halaman lain
- Tombol refresh manual di AppBar
- Informasi jumlah target aktif

### Target List
- Tambah target baru dengan nama dan jumlah utang
- Edit utang target yang sudah ada
- Hapus target dari daftar
- Pindahkan target ke blacklist
- Format currency otomatis (Rupiah)
- Validasi input dengan regex

### Blacklist
- Tambah orang ke blacklist dengan alasan
- Lihat daftar orang yang diblacklist
- Hapus dari blacklist
- Dialog konfirmasi untuk setiap aksi

##  **FUNGSI PENTING**

| Fungsi | File | Deskripsi |
|--------|------|-----------|
| `_calculateTotalDebt()` | home_page.dart | Menghitung total utang dari semua target |
| `_formatCurrency()` | target_list.dart | Format angka ke format Rupiah |
| `_login()` | login_page.dart | Validasi kredensial login |
| `_saveTarget()` | target_list.dart | Simpan data target ke SharedPreferences |
| `_addToBlacklist()` | blacklist.dart | Tambah orang ke blacklist |
| `_loadUserData()` | sidemenu.dart | Load data user dari SharedPreferences |

## **STRUKTUR DATA**

### SharedPreferences Keys
| Key | Type | Deskripsi |
|-----|------|-----------|
| `boss_name` | String | Nama boss yang login |
| `kode_wilayah` | String | Kode wilayah operasi |
| `target_names` | List<String> | Daftar nama target |
| `target_debts` | List<String> | Daftar jumlah utang |
| `blacklist_names` | List<String> | Daftar nama blacklist |
| `blacklist_reasons` | List<String> | Daftar alasan blacklist |

### Version 1.0.0 (18 Nov 2025)
- ✅ Implementasi login system
- ✅ Dashboard dengan kalkulasi total utang
- ✅ Target List dengan CRUD operations
- ✅ Blacklist management
- ✅ Navigation drawer dengan tema dark
- ✅ About page dengan informasi lengkap
- ✅ Auto-refresh functionality
- ✅ Local storage integration

## 👨‍💻 **DEVELOPER**

- **Mahasiswa**: H1D023035
- **Mata Kuliah**: Pemrograman Mobile
- **Tugas**: Praktikum Flutter
- **Tahun**: 2025
