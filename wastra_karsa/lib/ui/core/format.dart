/// Format tanggal sederhana berbahasa Indonesia (tanpa package tambahan).
const _hari = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat', 'Sabtu', 'Minggu'];
const _bulan = [
  'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
  'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des',
];

/// Contoh: "Jumat, 27 Nov 2026".
String formatTanggal(DateTime d) =>
    '${_hari[d.weekday - 1]}, ${d.day} ${_bulan[d.month - 1]} ${d.year}';

/// Contoh: "Jumat, 27 Nov 2026 · 19.00".
String formatTanggalJam(DateTime d) {
  final jam = d.hour.toString().padLeft(2, '0');
  final menit = d.minute.toString().padLeft(2, '0');
  return '${formatTanggal(d)} · $jam.$menit';
}

/// Contoh: 150000 -> "Rp 150.000".
String formatRupiah(int amount) {
  final digits = amount.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => '.',
      );
  return 'Rp $digits';
}
