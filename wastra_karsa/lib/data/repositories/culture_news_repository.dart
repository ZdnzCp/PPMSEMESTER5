import 'package:wastra_karsa/data/services/wastra_karsa_service.dart';
import 'package:wastra_karsa/domain/models/culture_news.dart';

/// Repository kabar budaya (dipakai fitur Kabar Budaya).
class CultureNewsRepository {
  CultureNewsRepository(this._service);

  final WastraKarsaService _service;

  Future<List<CultureNews>> getNews() async {
    final raw = await _service.fetchNews();
    return raw.map(CultureNews.fromJson).toList();
  }
}
