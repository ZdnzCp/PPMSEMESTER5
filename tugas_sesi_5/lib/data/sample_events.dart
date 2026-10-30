import '../models/event_item.dart';

/// Mengembalikan daftar baru (bisa dimodifikasi: kuota terisi bertambah).
List<EventItem> buildSampleEvents() => [
      EventItem(
        id: 'e01',
        title: 'Generative AI untuk Produktivitas Mahasiswa',
        speaker: 'Dr. Ratna Pertiwi, M.Kom.',
        category: EventCategory.ai,
        type: EventType.seminar,
        startDate: DateTime(2026, 11, 14),
        endDate: DateTime(2026, 11, 14),
        time: '09.00 - 12.00 WIB',
        venue: 'Aula Nusantara',
        description:
            'Pengenalan large language model, prompt engineering dasar, dan etika '
            'penggunaan AI generatif dalam perkuliahan dan riset.',
        price: 0,
        quota: 300,
        registered: 212,
      ),
      EventItem(
        id: 'e02',
        title: 'Workshop Flutter: Membangun Aplikasi Material 3',
        speaker: 'Aditya Nugraha',
        category: EventCategory.mobile,
        type: EventType.workshop,
        startDate: DateTime(2026, 11, 15),
        endDate: DateTime(2026, 11, 16),
        time: '08.30 - 16.00 WIB',
        venue: 'Ruang Workshop A',
        description:
            'Praktik langsung membuat aplikasi Flutter dengan Material 3, '
            'navigasi, form, dan manajemen state. Bawa laptop sendiri.',
        price: 75000,
        quota: 40,
        registered: 33,
      ),
      EventItem(
        id: 'e03',
        title: 'IoT Smart Campus dengan ESP32',
        speaker: 'Ir. Bagus Santoso, M.T.',
        category: EventCategory.iot,
        type: EventType.workshop,
        startDate: DateTime(2026, 11, 21),
        endDate: DateTime(2026, 11, 21),
        time: '09.00 - 15.00 WIB',
        venue: 'Lab IoT',
        description:
            'Merakit sensor suhu dan kelembapan, mengirim data via MQTT, dan '
            'menampilkan dashboard sederhana untuk kampus pintar.',
        price: 50000,
        quota: 30,
        registered: 30,
      ),
      EventItem(
        id: 'e04',
        title: 'Cybersecurity Awareness: Phishing & Social Engineering',
        speaker: 'Maya Kusuma, CEH',
        category: EventCategory.cybersecurity,
        type: EventType.seminar,
        startDate: DateTime(2026, 11, 22),
        endDate: DateTime(2026, 11, 22),
        time: '13.00 - 15.30 WIB',
        venue: 'Aula Nusantara',
        description:
            'Mengenali pola serangan phishing, deepfake, dan rekayasa sosial '
            'serta langkah praktis melindungi akun pribadi.',
        price: 0,
        quota: 250,
        registered: 120,
      ),
      EventItem(
        id: 'e05',
        title: 'Machine Learning dengan Python: Dari Data ke Model',
        speaker: 'Prof. Hendra Wijaya, Ph.D.',
        category: EventCategory.ai,
        type: EventType.workshop,
        startDate: DateTime(2026, 11, 28),
        endDate: DateTime(2026, 11, 29),
        time: '09.00 - 16.00 WIB',
        venue: 'Ruang Workshop B',
        description:
            'Alur kerja machine learning lengkap: pembersihan data, pelatihan '
            'model, evaluasi, dan penyajian hasil memakai Google Colab.',
        price: 100000,
        quota: 50,
        registered: 18,
      ),
      EventItem(
        id: 'e06',
        title: 'Mobile UI/UX: Dari Figma ke Flutter',
        speaker: 'Sinta Maharani',
        category: EventCategory.mobile,
        type: EventType.seminar,
        startDate: DateTime(2026, 12, 5),
        endDate: DateTime(2026, 12, 5),
        time: '10.00 - 12.00 WIB',
        venue: 'Ruang Seminar 1',
        description:
            'Menerjemahkan desain Figma menjadi widget Flutter yang responsif '
            'dan konsisten dengan design system.',
        price: 25000,
        quota: 120,
        registered: 64,
      ),
      EventItem(
        id: 'e07',
        title: 'Ethical Hacking 101: Capture The Flag',
        speaker: 'Rizky Pratama, OSCP',
        category: EventCategory.cybersecurity,
        type: EventType.workshop,
        startDate: DateTime(2026, 12, 12),
        endDate: DateTime(2026, 12, 12),
        time: '09.00 - 17.00 WIB',
        venue: 'Lab Jaringan',
        description:
            'Latihan CTF tingkat pemula: web exploitation dasar, forensik '
            'sederhana, dan kriptografi klasik di lingkungan terisolasi.',
        price: 60000,
        quota: 35,
        registered: 27,
      ),
      EventItem(
        id: 'e08',
        title: 'Edge AI & IoT: Deteksi Objek di Perangkat Kecil',
        speaker: 'Dr. Lestari Dewi, M.Sc.',
        category: EventCategory.iot,
        type: EventType.seminar,
        startDate: DateTime(2026, 12, 19),
        endDate: DateTime(2026, 12, 19),
        time: '09.30 - 12.00 WIB',
        venue: 'Aula Nusantara',
        description:
            'Menjalankan model ringan (TinyML) pada mikrokontroler dan '
            'perangkat edge untuk aplikasi IoT cerdas.',
        price: 0,
        quota: 200,
        registered: 95,
      ),
    ];
