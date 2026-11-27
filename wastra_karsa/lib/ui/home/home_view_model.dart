import 'package:flutter/foundation.dart';
import 'package:wastra_karsa/data/repositories/cultural_event_repository.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';
import 'package:wastra_karsa/domain/models/ticket.dart';

/// ViewModel Beranda: menggabungkan data event dan tiket.
class HomeViewModel extends ChangeNotifier {
  HomeViewModel(this._eventRepository, this._ticketRepository) {
    // Saat tiket dicentang di Tiketku, Beranda ikut diperbarui.
    _ticketRepository.addListener(notifyListeners);
  }

  final CulturalEventRepository _eventRepository;
  final TicketRepository _ticketRepository;

  List<CulturalEvent> _events = [];
  EventCategory? _selectedCategory; // null = event hari ini
  bool _isLoading = true;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  EventCategory? get selectedCategory => _selectedCategory;

  /// Event hari ini, atau event kategori yang dipilih.
  List<CulturalEvent> get events {
    final category = _selectedCategory;
    final list = _events
        .where(
          (e) => category == null ? _isToday(e.date) : e.category == category,
        )
        .toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  /// Tiket yang belum hadir, urut dari yang terdekat.
  List<Ticket> get pendingTickets {
    final list = _ticketRepository.unattendedTickets;
    list.sort((a, b) => a.eventDate.compareTo(b.eventDate));
    return list;
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await Future.wait([_loadEvents(), _ticketRepository.loadTickets()]);
    } catch (_) {
      _error = 'Beranda belum dapat dimuat. Silakan coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _loadEvents() async {
    _events = await _eventRepository.getEvents();
  }

  /// Pilih kategori, atau null untuk "Hari ini".
  void selectCategory(EventCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  bool _isToday(DateTime d) {
    final now = DateTime.now();
    return d.year == now.year && d.month == now.month && d.day == now.day;
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _ticketRepository.removeListener(notifyListeners);
    super.dispose();
  }
}
