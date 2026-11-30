# MyPortfolio Mobile

[![CI](https://github.com/Vindicatree/my-portfolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/Vindicatree/my-portfolio_mobile/actions/workflows/main.yaml)

Aplikasi portofolio pribadi berbasis Flutter yang terhubung ke backend Django REST Framework. Bagian **Pengalaman** dapat dibaca publik; penambahan pengalaman memerlukan login dengan token.

## Menjalankan proyek

Pastikan Flutter SDK yang memenuhi constraint di `pubspec.yaml` dan perangkat atau emulator tersedia. Dari folder proyek, jalankan:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8000
```

`10.0.2.2` adalah alamat host komputer dari Android Emulator. Untuk Chrome dengan Django lokal, gunakan:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

Untuk memformat dan memeriksa kode secara lokal:

```bash
dart format --output=none --set-exit-if-changed lib
flutter analyze
```

Backend Django: [Vindicatree/myportofolio](https://github.com/Vindicatree/myportofolio). Base URL deployment yang dipakai workflow CI adalah `https://nathanael-orrick-myportofolio.pws.cs.ui.ac.id`; endpoint bagian Pengalaman adalah `/api/v1/experiences/`. Untuk mencoba lokal, jalankan backend dengan `python manage.py runserver`.

Workflow GitHub Actions menjalankan pemeriksaan Flutter dan membangun APK release. APK tersedia pada artefak `app-release-apk` di halaman Actions untuk workflow yang berhasil.

## Struktur kode

- `lib/main.dart` menginisialisasi aplikasi, tema, dan `MaterialApp`.
- `lib/screens/menu.dart` berisi halaman utama, kartu identitas (`InfoCard`), dan model data aksi (`ItemHomepage`).
- `lib/screens/experience_form.dart` berisi form tambah pengalaman, validasi, pengiriman data terautentikasi, serta konfirmasi.
- `lib/screens/education_form.dart` berisi form pendidikan, validasi input dan rentang tanggal, serta dialog ringkasan.
- `lib/widgets/left_drawer.dart` berisi drawer untuk berpindah antara halaman utama, form proyek, dan form pendidikan.
- `lib/widgets/project_card.dart` berisi kartu aksi (`ItemCard`) dan navigasi ke form dari halaman utama.
- `lib/screens/experience_list_screen.dart` dan `experience_detail_screen.dart` menampilkan daftar publik dan detail pengalaman.
- `lib/services/api_client.dart` menangani komunikasi API; `lib/services/auth_state.dart` menyimpan status token selama aplikasi berjalan.

## Tugas 7

1. **Widget tree dan hubungan parent-child**

   Widget tree adalah susunan widget yang membentuk antarmuka Flutter. Widget parent menempatkan atau mengatur widget child; child dapat menjadi bagian dari layout parent dan menerima informasi seperti batas ukuran serta `BuildContext`. Contohnya, `MaterialApp` menjadi akar aplikasi, `Scaffold` mengatur `AppBar` dan `body`, lalu `Column` menyusun `Row`, kartu identitas, teks sambutan, dan grid aksi. Perubahan pada susunan parent dapat memengaruhi posisi dan ukuran child.

2. **Widget yang digunakan dan fungsinya**

   `MaterialApp` menyediakan struktur aplikasi Material, tema, dan halaman awal. `Scaffold` menyediakan kerangka halaman; `AppBar` menampilkan bilah atas. `Padding` memberi jarak, `Column` menyusun isi vertikal, `Row` menyusun kartu identitas horizontal, dan `Expanded` membagi lebar baris. `SizedBox` memberi jarak, `Center` memusatkan isi, dan `GridView.count` menyusun kartu aksi dalam grid. `Card` membungkus informasi profil, sedangkan `Container` mengatur isi dan padding. `Text` menampilkan judul, identitas, sambutan, dan label. `Material` memberi latar kartu aksi, sementara `InkWell` menangani sentuhan dan efek interaksi. `Icon` menampilkan ikon aksi, dan `SnackBar` memberi umpan balik setelah kartu ditekan. `InfoCard` dan `ItemCard` adalah widget buatan proyek untuk menampilkan kartu profil dan aksi; `MyApp` dan `MyHomePage` menyusun aplikasi dan halaman utamanya.

3. **Fungsi `MaterialApp`**

   `MaterialApp` menyiapkan fitur dasar aplikasi bergaya Material, seperti tema, navigasi, dan konfigurasi halaman. Widget ini umum dipakai sebagai root agar pengaturan tersebut tersedia bagi widget di bawahnya. Dalam proyek ini, `MyApp` mengembalikan `MaterialApp` yang mengatur tema dan membuka `MyHomePage`.

4. **`StatelessWidget` dan `StatefulWidget`**

   `StatelessWidget` cocok ketika tampilan hanya bergantung pada konfigurasi yang diberikan dan tidak menyimpan state yang berubah selama widget hidup. `StatefulWidget` digunakan ketika ada state yang berubah dan perubahan itu perlu membangun ulang tampilan, misalnya nilai penghitung setelah tombol ditekan. Halaman proyek ini memakai `StatelessWidget` karena data identitas dan daftar kartu ditetapkan saat halaman dibuat; `InkWell` hanya meminta `ScaffoldMessenger` menampilkan `SnackBar`, tanpa menyimpan state halaman.

5. **`BuildContext`**

   `BuildContext` menunjukkan posisi sebuah widget di dalam widget tree. Flutter memakainya untuk menemukan informasi atau layanan dari ancestor, misalnya mengambil warna tema dengan `Theme.of(context)` atau menampilkan `SnackBar` melalui `ScaffoldMessenger.of(context)`. Parameter `context` pada `build` membuat widget dapat mengakses informasi tersebut dari posisinya di tree.

6. **Hot reload dan hot restart**

   Hot reload menerapkan perubahan kode ke aplikasi yang sedang berjalan dan mempertahankan state yang ada; proses ini tidak menjalankan ulang `main()` atau `initState()`. Hot restart memulai ulang aplikasi dari `main()`, sehingga state di memori dibuat kembali. Gunakan hot restart saat perubahan bergantung pada inisialisasi awal yang tidak diulang oleh hot reload. Jika perubahan menyentuh konfigurasi native atau proses build, aplikasi mungkin perlu dihentikan lalu dijalankan kembali dengan full restart.

## Penggunaan AI

Proyek ini berangkat dari aplikasi Tutorial 08. Untuk Tugas 7, saya menggunakan OpenAI Codex sebagai alat bantu untuk membandingkan implementasi dengan checklist, membahas perbaikan yang diperlukan, dan menyusun draf dokumentasi. Atas arahan saya, Codex membantu menerapkan perubahan terbatas pada data kartu profil, warna kartu aksi, dan batas baris nama. Struktur dan fitur dasar aplikasi tetap dikembangkan dari proyek Tutorial 08.

### Tugas 8

1. `Navigator.push()` membuka halaman baru di atas halaman saat ini. `Navigator.pushReplacement()` mengganti halaman saat ini, sedangkan `Navigator.pop()` menutup halaman teratas dan kembali ke halaman sebelumnya. Kartu **Tambah Pendidikan** memakai `Navigator.push()`, jadi tombol kembali membawa pengguna ke halaman utama. Opsi Home pada drawer memakai `Navigator.pushReplacement()` agar pengguna langsung kembali ke halaman utama.

2. `Scaffold` menjadi kerangka tiap halaman. `AppBar` menampilkan judul, sementara `Drawer` menyediakan navigasi yang sama dari halaman utama maupun halaman formulir. Keduanya menggunakan warna utama aplikasi dari `Theme.of(context).colorScheme.primary` agar tampilannya tetap serasi.

3. Input disusun vertikal supaya urutannya mudah diikuti. `Padding` dan `SizedBox` memberi ruang di antara kolom. Formulir dibungkus `SingleChildScrollView` agar tetap bisa digulir di layar pendek atau saat papan ketik terbuka, termasuk untuk menjangkau tombol Simpan.

4. `GlobalKey<FormState>` digunakan untuk mengakses `Form`. Setiap kolom memiliki `validator`, lalu `validate()` menjalankan semua validator saat tombol Simpan ditekan. Nama institusi yang kosong atau hanya berisi spasi, misalnya, akan ditolak. Jenis kolom atau papan ketik yang sesuai membantu pengguna mengisi data, tetapi aplikasi tetap perlu memeriksa nilainya. Pada formulir ini, tanggal mulai dan tanggal selesai juga diperiksa agar urutannya benar.

#### Penggunaan AI pada Tugas 8

Saya menggunakan OpenAI Codex untuk merangkum instruksi Tugas 8 dan menyimpulkan bagian aplikasi yang perlu dikerjakan. 

#### Rencana pemisahan commit Tugas 8

Perubahan Tugas 8 dapat dipisahkan menjadi commit deskriptif berikut:

1. `add education form with validation and summary`
2. `add education form navigation from home and drawer`
3. `document task 8 reflections and AI usage`

### Assignment 9

1. Model `Experience` memetakan properti Dart ke field JSON DRF, jadi saya tidak perlu menyusun `Map` dan nama field secara manual di widget. `fieldRename: FieldRename.snake` mengubah `startedAt` menjadi `started_at`. `id` memakai `includeToJson: false` karena nilainya dibuat server. Tanpa pemetaan ini, tanggal bisa terkirim dengan nama yang salah dan tidak terbaca backend.

2. Future GET dibuat di `initState()` agar rebuild layar tidak mengirim request yang sama berulang kali. `ApiException` menyimpan status respons, sehingga aplikasi bisa membedakan kegagalan biasa dari 401. Kalau kegagalan hanya dikembalikan sebagai `null`, penyebabnya lebih sulit diketahui dan ditangani.

3. `SessionAuthentication` memakai sesi dan cookie browser, seperti saat masuk ke situs Django. `TokenAuthentication` memakai token pada header `Authorization`, cara yang digunakan aplikasi Flutter untuk meminta akses ke API. Backend tetap menyediakan session authentication agar login di situs dan Django Admin tetap berfungsi.

4. Job `build` memakai `very_good_workflows` untuk memasang dependency, menjalankan code generation, memeriksa format dan analyzer, lalu menjalankan test. Job `build_apk` membangun APK release dan mengunggahnya sebagai `app-release-apk`. File `*.g.dart` tidak disimpan di Git karena dapat dibuat dari model sumber. CI membuat file itu sebelum memeriksa dan membangun aplikasi.

#### Penggunaan AI pada Tugas 9

Saya menggunakan OpenAI Codex untuk merangkum checklist Tugas 9 dan membandingkannya dengan proyek. Dengan PDF dan kode proyek sebagai konteks, saya meminta bantuan untuk meng-highlight bagian yang perlu gua ganti/fokuskan dalam tugas 9.

