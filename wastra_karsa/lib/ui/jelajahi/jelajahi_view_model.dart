import 'package:flutter/foundation.dart';
import 'package:wastra_karsa/data/repositories/cultural_event_repository.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';

/// ViewModel halaman Jelajahi: daftar event per kategori.
class JelajahiViewModel extends ChangeNotifier {
  JelajahiViewModel(this._repository);

  final CulturalEventRepository _repository;

  List<CulturalEvent> _events = [];
  EventCategory _selectedCategory = EventCategory.pertunjukan;
  bool _isLoading = true;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  EventCategory get selectedCategory => _selectedCategory;

  /// Event pada kategori terpilih, urut berdasarkan tanggal.
  List<CulturalEvent> get events {
    final list = _events.where((e) => e.category == _selectedCategory).toList();
    list.sort((a, b) => a.date.compareTo(b.date));
    return list;
  }

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _events = await _repository.getEvents();
    } catch (_) {
      _error = 'Daftar event belum dapat dimuat. Silakan coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectCategory(EventCategory category) {
    _selectedCategory = category;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
