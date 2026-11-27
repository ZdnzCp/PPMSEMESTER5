/// Service: simulasi server dengan data contoh (JSON mentah).
/// Repository yang mengubahnya menjadi model lewat fromJson().
class WastraKarsaService {
  static const _delay = Duration(milliseconds: 800);

  /// Tanggal relatif terhadap hari ini, supaya selalu ada event "hari ini".
  static String _iso(int daysFromNow, int hour) {
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day + daysFromNow,
      hour,
    ).toIso8601String();
  }

  Future<List<Map<String, dynamic>>> fetchEvents() async {
    await Future.delayed(_delay);
    return [
      {
        'id': 'e1',
        'title': 'Pentas Tari Klasik Gaya Yogyakarta',
        'category': 'pertunjukan',
        'city': 'Yogyakarta',
        'venue': 'Kraton Yogyakarta',
        'date': _iso(0, 19),
        'description':
            'Tari klasik Jawa dengan iringan gamelan di pelataran keraton.',
        'price': 150000,
      },
      {
        'id': 'e2',
        'title': 'Wayang Kulit Lakon Bima Suci',
        'category': 'pertunjukan',
        'city': 'Jakarta',
        'venue': 'Taman Ismail Marzuki',
        'date': _iso(3, 20),
        'description': 'Pagelaran wayang kulit purwa bersama dalang senior.',
        'price': 125000,
      },
      {
        'id': 'e3',
        'title': 'Tari Legong Kraton',
        'category': 'pertunjukan',
        'city': 'Bali',
        'venue': 'Ubud Palace',
        'date': _iso(1, 19),
        'description': 'Pertunjukan Tari Legong khas Bali dengan iringan gamelan Semar Pagulingan.',
        'price': 130000,
      },
      {
        'id': 'e4',
        'title': 'Gelar Degung dan Tari Jaipong',
        'category': 'pertunjukan',
        'city': 'Sukabumi',
        'venue': 'Lapang Merdeka Sukabumi',
        'date': _iso(6, 16),
        'description': 'Pertunjukan seni Sunda yang menampilkan degung, jaipong, dan angklung.',
        'price': 50000,
      },
      {
        'id': 'e5',
        'title': 'Pameran Batik Nusantara',
        'category': 'pameran',
        'city': 'Jakarta',
        'venue': 'Museum Tekstil Jakarta',
        'date': _iso(5, 10),
        'description': 'Koleksi batik dari berbagai daerah, lengkap dengan kisah dan maknanya.',
        'price': 35000,
      },
      {
        'id': 'e6',
        'title': 'Pameran Topeng Nusantara',
        'category': 'pameran',
        'city': 'Yogyakarta',
        'venue': 'Museum Sonobudoyo',
        'date': _iso(0, 10),
        'description': 'Koleksi topeng dari Jawa, Bali, dan Cirebon beserta kisah di baliknya.',
        'price': 30000,
      },
      {
        'id': 'e7',
        'title': 'Festival Jajanan Tradisional',
        'category': 'kuliner',
        'city': 'Sukabumi',
        'venue': 'Lapang Merdeka Sukabumi',
        'date': _iso(2, 11),
        'description':
            'Nikmati mochi, geulis, wajit, dan jajanan khas Sukabumi lainnya.',
        'price': 25000,
      },
      {
        'id': 'e8',
        'title': 'Pasar Rempah dan Jamu Nusantara',
        'category': 'kuliner',
        'city': 'Jakarta',
        'venue': 'Kota Tua Jakarta',
        'date': _iso(0, 9),
        'description':
            'Jelajahi rempah Nusantara dan cicipi jamu dari berbagai daerah.',
        'price': 40000,
      },
      {
        'id': 'e9',
        'title': 'Lokakarya Tenun Ikat',
        'category': 'kerajinan',
        'city': 'Bali',
        'venue': 'Neka Art Museum, Ubud',
        'date': _iso(4, 13),
        'description':
            'Pelajari teknik dasar tenun ikat bersama pengrajin lokal.',
        'price': 200000,
      },
      {
        'id': 'e10',
        'title': 'Lokakarya Membatik Tulis',
        'category': 'kerajinan',
        'city': 'Yogyakarta',
        'venue': 'Kampung Wisata Taman Sari',
        'date': _iso(0, 14),
        'description':
            'Praktik membatik tulis dari menggambar hingga pewarnaan.',
        'price': 175000,
      },
      {
        'id': 'e11',
        'title': 'Bedah Buku Sastra Jawa Modern',
        'category': 'literasi',
        'city': 'Yogyakarta',
        'venue': 'Taman Budaya Yogyakarta',
        'date': _iso(7, 15),
        'description':
            'Diskusi sastra Jawa modern bersama penulis dan peneliti.',
        'price': 20000,
      },
      {
        'id': 'e12',
        'title': 'Malam Puisi Nusantara',
        'category': 'literasi',
        'city': 'Jakarta',
        'venue': 'Taman Ismail Marzuki',
        'date': _iso(4, 19),
        'description': 'Pembacaan puisi dalam beragam bahasa daerah.',
        'price': 30000,
      },
    ];
  }

  Future<List<Map<String, dynamic>>> fetchTickets() async {
    await Future.delayed(_delay);
    return [
      {
        'id': 't1',
        'eventId': 'e1',
        'eventTitle': 'Pentas Tari Klasik Gaya Yogyakarta',
        'venue': 'Kraton Yogyakarta',
        'eventDate': _iso(0, 19),
        'ticketType': 'Reguler',
        'code': 'WK-0001',
        'isAttended': false,
      },
      {
        'id': 't2',
        'eventId': 'e3',
        'eventTitle': 'Tari Legong Kraton',
        'venue': 'Ubud Palace',
        'eventDate': _iso(1, 19),
        'ticketType': 'VIP',
        'code': 'WK-0002',
        'isAttended': false,
      },
      {
        'id': 't3',
        'eventId': 'e5',
        'eventTitle': 'Pameran Batik Nusantara',
        'venue': 'Museum Tekstil Jakarta',
        'eventDate': _iso(5, 10),
        'ticketType': 'Reguler',
        'code': 'WK-0003',
        'isAttended': false,
      },
      {
        'id': 't4',
        'eventId': 'e7',
        'eventTitle': 'Festival Jajanan Tradisional',
        'venue': 'Lapang Merdeka Sukabumi',
        'eventDate': _iso(2, 11),
        'ticketType': 'Reguler',
        'code': 'WK-0004',
        'isAttended': false,
      },
      {
        'id': 't5',
        'eventId': 'e10',
        'eventTitle': 'Lokakarya Membatik Tulis',
        'venue': 'Kampung Wisata Taman Sari',
        'eventDate': _iso(0, 14),
        'ticketType': 'Peserta',
        'code': 'WK-0005',
        'isAttended': false,
      },
      {
        'id': 't6',
        'eventId': 'e12',
        'eventTitle': 'Malam Puisi Nusantara',
        'venue': 'Taman Ismail Marzuki',
        'eventDate': _iso(-3, 19),
        'ticketType': 'Reguler',
        'code': 'WK-0006',
        'isAttended': true,
      },
    ];
  }

  Future<List<Map<String, dynamic>>> fetchNews() async {
    await Future.delayed(_delay);
    return [
      {
        'id': 'n1',
        'title': 'Batik Tulis Yogyakarta Kembali Diminati Generasi Muda',
        'summary': 'Sejumlah sanggar melaporkan peningkatan peserta lokakarya batik tulis dari kalangan mahasiswa.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-1, 8),
      },
      {
        'id': 'n2',
        'title': 'Tari Legong Dipentaskan Rutin di Ubud Setiap Pekan',
        'summary': 'Pementasan Legong di Ubud Palace menjadi agenda tetap untuk memperkenalkan seni tari Bali.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-2, 9),
      },
      {
        'id': 'n3',
        'title': 'Angklung dan Degung Sukabumi Tampil di Panggung Kota',
        'summary': 'Komunitas seni Sukabumi menyiapkan gelar kesenian Sunda untuk warga dan wisatawan.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-3, 10),
      },
      {
        'id': 'n4',
        'title': 'Museum Tekstil Jakarta Tambah Koleksi Kain Tenun',
        'summary': 'Koleksi baru berupa tenun dari Nusa Tenggara akan dipamerkan bersama batik pesisir.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-4, 11),
      },
      {
        'id': 'n5',
        'title': 'Jamu dan Rempah Nusantara Diangkat dalam Pasar Kuliner',
        'summary': 'Pasar rempah di Kota Tua mengajak pengunjung mengenal khasiat dan sejarah jamu tradisional.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-5, 12),
      },
      {
        'id': 'n6',
        'title': 'Sastra Daerah Mendapat Ruang Baru di Taman Ismail Marzuki',
        'summary': 'Malam puisi dan bedah buku menghadirkan karya berbahasa Jawa, Sunda, dan Bali.',
        'source': 'Redaksi WastraKarsa',
        'publishedAt': _iso(-6, 13),
      },
    ];
  }
}
