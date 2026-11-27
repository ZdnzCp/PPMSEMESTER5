import 'package:flutter/foundation.dart';
import 'package:wastra_karsa/data/repositories/culture_news_repository.dart';
import 'package:wastra_karsa/domain/models/culture_news.dart';

/// ViewModel fitur Kabar Budaya.
class KabarBudayaViewModel extends ChangeNotifier {
  KabarBudayaViewModel(this._repository);

  final CultureNewsRepository _repository;

  List<CultureNews> _news = [];
  bool _isLoading = false;
  String? _error;
  bool _disposed = false;

  bool get isLoading => _isLoading;
  String? get error => _error;

  /// Daftar berita (hanya-baca).
  List<CultureNews> get news => List.unmodifiable(_news);

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final result = await _repository.getNews();
      // Berita terbaru di atas.
      _news = [...result]
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
    } catch (_) {
      _error = 'Berita budaya belum dapat dimuat. Silakan coba lagi.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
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
