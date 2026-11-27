import 'package:flutter/foundation.dart';
import 'package:wastra_karsa/data/services/wastra_karsa_service.dart';
import 'package:wastra_karsa/domain/models/ticket.dart';

/// Repository tiket. Berupa ChangeNotifier supaya Beranda dan badge tab
/// Tiketku ikut berubah saat tiket dicentang.
class TicketRepository extends ChangeNotifier {
  TicketRepository(this._service);

  final WastraKarsaService _service;

  List<Ticket> _tickets = [];
  Future<void>? _loadFuture;

  List<Ticket> get tickets => List.unmodifiable(_tickets);

  List<Ticket> get unattendedTickets =>
      _tickets.where((t) => !t.isAttended).toList();

  List<Ticket> get attendedTickets =>
      _tickets.where((t) => t.isAttended).toList();

  /// Jumlah tiket belum hadir (untuk badge).
  int get unattendedCount => unattendedTickets.length;

  /// Ambil tiket dari service. Aman dipanggil berkali-kali oleh beberapa
  /// halaman: data hanya diambil sekali, kecuali sebelumnya gagal.
  Future<void> loadTickets() => _loadFuture ??= _fetch();

  Future<void> _fetch() async {
    try {
      final raw = await _service.fetchTickets();
      _tickets = raw.map(Ticket.fromJson).toList();
      notifyListeners();
    } catch (_) {
      _loadFuture = null; // izinkan coba lagi
      rethrow;
    }
  }

  /// Ubah status hadir sebuah tiket lalu beri tahu pendengar.
  void setAttended(String ticketId, bool attended) {
    _tickets = [
      for (final t in _tickets)
        if (t.id == ticketId) t.copyWith(isAttended: attended) else t,
    ];
    notifyListeners();
  }
}
