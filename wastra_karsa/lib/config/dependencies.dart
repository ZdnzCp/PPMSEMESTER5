import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:wastra_karsa/data/repositories/cultural_event_repository.dart';
import 'package:wastra_karsa/data/repositories/culture_news_repository.dart';
import 'package:wastra_karsa/data/repositories/ticket_repository.dart';
import 'package:wastra_karsa/data/services/wastra_karsa_service.dart';

/// Mendaftarkan Service dan semua Repository untuk seluruh aplikasi.
/// Ambil di mana saja dengan `context.read()`.
class AppDependencies extends StatelessWidget {
  const AppDependencies({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => WastraKarsaService()),
        Provider(
          create: (context) => CulturalEventRepository(context.read()),
        ),
        // ChangeNotifierProvider: repository tiket bisa diamati UI.
        ChangeNotifierProvider(
          create: (context) => TicketRepository(context.read()),
        ),
        Provider(
          create: (context) => CultureNewsRepository(context.read()),
        ),
      ],
      child: child,
    );
  }
}
