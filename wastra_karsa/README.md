# WastraKarsa

**Tema:** Aplikasi ticketing event budaya Indonesia (mirip Eventbrite, khusus budaya), sebagai official partner penyelenggara sehingga event terkurasi dan tiket resmi.

## Alasan Memilih Tema

Indonesia punya banyak event budaya, tetapi informasinya tersebar dan tiketnya sering sulit dipastikan keasliannya. Karena itu saya memilih tema ticketing budaya yang terkurasi, dengan event dari penyelenggara resmi di Jakarta, Yogyakarta, Bali, dan Sukabumi. Tema ini juga cocok untuk tugas arsitektur berlapis karena punya tiga jenis data yang jelas: event, tiket yang bisa dicentang, dan berita budaya.

## Pemetaan Data

| Jenis Data     | Model           | Keterangan                                                                                     |
| -------------- | --------------- | ---------------------------------------------------------------------------------------------- |
| Data utama     | `CulturalEvent` | Event budaya dengan kategori (Pertunjukan, Pameran, Kuliner, Kerajinan, Literasi) dan tanggal. |
| Data aksi      | `Ticket`        | Tiket yang bisa dicentang sebagai "sudah hadir" (punya `copyWith()`).                          |
| Data informasi | `CultureNews`   | Kabar budaya, dipakai oleh fitur buatan sendiri.                                               |

## Fitur Buatan Sendiri: Kabar Budaya

Kabar Budaya adalah tab yang menampilkan berita seputar dunia budaya Indonesia, misalnya kabar pameran batik, pementasan tari, dan festival kuliner tradisional. Berita diambil lewat `CultureNewsRepository` miliknya sendiri dan dikelola oleh `KabarBudayaViewModel`, lalu ditampilkan dengan urutan terbaru di atas. Halaman ini punya tampilan loading dan error (dengan tombol "Coba lagi").

## Screenshot

### Setiap Tab

[Beranda](screenshots/beranda.png)
[Jelajahi](screenshots/jelajahi.png)

[Tiketku](screenshots/tiketku.png)
[Kabar Budaya](screenshots/kabar_budaya.png)

### Beranda Sebelum dan Sesudah Tiket Dicentang

[Beranda sebelum](screenshots/beranda_sebelum.png)  
[Beranda sesudah](screenshots/beranda_sesudah.png)

## Hasil `flutter test`

```text
PS D:\IT\codes\Flut1\wastra_karsa> flutter test         
00:01 +4: All tests passed!
```

## Video Penjelasan
[Video Penjelasan](https://youtu.be/7d8184JpNzo)