import 'event_item.dart';

enum ParticipantType {
  mahasiswa('Mahasiswa'),
  umum('Umum'),
  profesional('Dosen / Profesional');

  const ParticipantType(this.label);
  final String label;
}

enum SeminarKit {
  none('Tanpa kit', 'Hanya akses acara', 0),
  basic('Kit Basic', 'Tote bag + notebook', 25000),
  premium('Kit Premium', 'Kaos + sertifikat cetak + tote bag', 60000);

  const SeminarKit(this.label, this.description, this.price);
  final String label;
  final String description;
  final int price;
}

/// Model tiket hasil pendaftaran.
class RegistrationTicket {
  RegistrationTicket({
    required this.id,
    required this.event,
    required this.name,
    required this.nim,
    required this.email,
    required this.whatsapp,
    required this.participantType,
    required this.attendanceDate,
    required this.kit,
    required this.donation,
    required this.registeredAt,
  });

  final String id;
  final EventItem event;
  final String name;
  final String nim;
  final String email;
  final String whatsapp;
  final ParticipantType participantType;
  final DateTime attendanceDate;
  final SeminarKit kit;
  final int donation;
  final DateTime registeredAt;

  String get code => 'NEH-$id';
  int get total => event.price + kit.price + donation;
}

/// 125000 -> "Rp 125.000" (0 -> "Gratis")
String formatRupiah(int value, {bool zeroAsFree = true}) {
  if (value == 0) return zeroAsFree ? 'Gratis' : 'Rp 0';
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}
