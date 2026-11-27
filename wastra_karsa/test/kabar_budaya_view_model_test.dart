import 'package:flutter_test/flutter_test.dart';
import 'package:wastra_karsa/data/repositories/culture_news_repository.dart';
import 'package:wastra_karsa/data/services/wastra_karsa_service.dart';
import 'package:wastra_karsa/ui/kabar_budaya/kabar_budaya_view_model.dart';

/// Service palsu: data berita instan tanpa delay, atau gagal sesuai kebutuhan.
class FakeService extends WastraKarsaService {
  FakeService({this.shouldFail = false});

  final bool shouldFail;

  @override
  Future<List<Map<String, dynamic>>> fetchNews() async {
    if (shouldFail) throw Exception('server error');
    return [
      {
        'id': 'n1',
        'title': 'Berita Lama',
        'summary': 'Ringkasan berita lama.',
        'source': 'Tes',
        'publishedAt': '2026-11-01T08:00:00.000',
      },
      {
        'id': 'n2',
        'title': 'Berita Baru',
        'summary': 'Ringkasan berita baru.',
        'source': 'Tes',
        'publishedAt': '2026-11-20T08:00:00.000',
      },
    ];
  }
}

KabarBudayaViewModel buildViewModel({bool shouldFail = false}) {
  return KabarBudayaViewModel(
    CultureNewsRepository(FakeService(shouldFail: shouldFail)),
  );
}

void main() {
  group('KabarBudayaViewModel', () {
    test('load() mengisi daftar berita dan isLoading kembali false', () async {
      final vm = buildViewModel();

      await vm.load();

      expect(vm.news.length, 2);
      expect(vm.isLoading, isFalse);
      expect(vm.error, isNull);
    });

    test('isLoading bernilai true selama load() berjalan', () async {
      final vm = buildViewModel();

      final future = vm.load();
      expect(vm.isLoading, isTrue);

      await future;
      expect(vm.isLoading, isFalse);
    });

    test('berita diurutkan dari yang terbaru', () async {
      final vm = buildViewModel();

      await vm.load();

      expect(vm.news.first.title, 'Berita Baru');
      expect(vm.news.last.title, 'Berita Lama');
    });

    test('load() yang gagal mengisi error dan daftar tetap kosong', () async {
      final vm = buildViewModel(shouldFail: true);

      await vm.load();

      expect(vm.error, isNotNull);
      expect(vm.news, isEmpty);
      expect(vm.isLoading, isFalse);
    });
  });
}
