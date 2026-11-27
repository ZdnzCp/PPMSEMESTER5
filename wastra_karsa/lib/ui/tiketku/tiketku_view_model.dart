import 'package:flutter/foundation.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/domain/models/ticket.dart';

/// ViewModel halaman Tiketku.
class TiketkuViewModel extends ChangeNotifier {
  TiketkuViewModel(this._repository) {
    // Teruskan perubahan repository (saat tiket dicentang) ke View.
    _repository.addListener(notifyListeners);
  }

  final TicketRepository _repository;

  bool _isLoading = true;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<Ticket> get unattended => _repository.unattendedTickets;
  List<Ticket> get attended => _repository.attendedTickets;

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await _repository.loadTickets();
    } catch (_) {
      _error = 'Gagal memuat tiket. Periksa koneksi lalu coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Centang atau batalkan centang sebuah tiket.
  void setAttended(Ticket ticket, bool attended) =>
      _repository.setAttended(ticket.id, attended);

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _repository.removeListener(notifyListeners);
    super.dispose();
  }
}
