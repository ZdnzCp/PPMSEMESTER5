import 'package:wastra_karsa/data/services/wastra_karsa_service.dart';
import 'package:wastra_karsa/domain/models/cultural_event.dart';

/// Repository event budaya: mengambil JSON dari service lalu mengubahnya jadi model.
class CulturalEventRepository {
  CulturalEventRepository(this._service);

  final WastraKarsaService _service;

  Future<List<CulturalEvent>> getEvents() async {
    final raw = await _service.fetchEvents();
    return raw.map(CulturalEvent.fromJson).toList();
  }
}
