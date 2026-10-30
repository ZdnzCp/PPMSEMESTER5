import 'package:flutter/material.dart';

/// Denah venue yang bisa digeser dan diperbesar (InteractiveViewer).
class VenueMapViewer extends StatefulWidget {
  const VenueMapViewer({super.key});

  @override
  State<VenueMapViewer> createState() => _VenueMapViewerState();
}

class _VenueMapViewerState extends State<VenueMapViewer> {
  final _controller = TransformationController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: scheme.outlineVariant),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: InteractiveViewer(
                      transformationController: _controller,
                      minScale: 1,
                      maxScale: 5,
                      boundaryMargin: const EdgeInsets.all(48),
                      child: Center(
                        child: AspectRatio(
                          aspectRatio: 1.6,
                          child: CustomPaint(painter: _VenuePainter(scheme)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: IconButton.filledTonal(
                  tooltip: 'Reset zoom',
                  icon: const Icon(Icons.center_focus_strong_rounded),
                  onPressed: () => _controller.value = Matrix4.identity(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Cubit untuk zoom, geser untuk menjelajah denah',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: scheme.onSurfaceVariant),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        const _Legend(),
      ],
    );
  }
}

enum _RoomKind { hall, workshop, lab, facility, entrance }

class _Room {
  const _Room(this.name, this.x, this.y, this.w, this.h, this.kind);
  final String name;
  final double x, y, w, h; // pecahan 0..1 dari ukuran kanvas
  final _RoomKind kind;
}

const _rooms = <_Room>[
  _Room('Aula Nusantara\n(Seminar Utama)', 0.03, 0.05, 0.46, 0.42, _RoomKind.hall),
  _Room('Ruang\nWorkshop A', 0.52, 0.05, 0.22, 0.2, _RoomKind.workshop),
  _Room('Ruang\nWorkshop B', 0.76, 0.05, 0.21, 0.2, _RoomKind.workshop),
  _Room('Lab IoT', 0.52, 0.28, 0.22, 0.19, _RoomKind.lab),
  _Room('Lab Jaringan', 0.76, 0.28, 0.21, 0.19, _RoomKind.lab),
  _Room('Expo &\nBooth Sponsor', 0.03, 0.55, 0.3, 0.25, _RoomKind.facility),
  _Room('Food Court', 0.36, 0.55, 0.28, 0.25, _RoomKind.facility),
  _Room('Mushola', 0.67, 0.55, 0.14, 0.25, _RoomKind.facility),
  _Room('Toilet', 0.84, 0.55, 0.13, 0.25, _RoomKind.facility),
  _Room('Meja Registrasi & Pintu Masuk', 0.25, 0.86, 0.5, 0.11, _RoomKind.entrance),
];

class _VenuePainter extends CustomPainter {
  _VenuePainter(this.scheme);
  final ColorScheme scheme;

  Color _fill(_RoomKind k) => switch (k) {
        _RoomKind.hall => scheme.primaryContainer,
        _RoomKind.workshop => scheme.secondaryContainer,
        _RoomKind.lab => scheme.tertiaryContainer,
        _RoomKind.facility => scheme.surfaceContainerHigh,
        _RoomKind.entrance => scheme.inversePrimary,
      };

  Color _text(_RoomKind k) => switch (k) {
        _RoomKind.hall => scheme.onPrimaryContainer,
        _RoomKind.workshop => scheme.onSecondaryContainer,
        _RoomKind.lab => scheme.onTertiaryContainer,
        _RoomKind.facility => scheme.onSurface,
        _RoomKind.entrance => scheme.onSurface,
      };

  @override
  void paint(Canvas canvas, Size size) {
    // Koridor
    final corridor = Paint()..color = scheme.surface;
    canvas.drawRect(Offset.zero & size, corridor);

    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..color = scheme.outline;

    for (final r in _rooms) {
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          r.x * size.width,
          r.y * size.height,
          r.w * size.width,
          r.h * size.height,
        ),
        const Radius.circular(8),
      );
      canvas.drawRRect(rect, Paint()..color = _fill(r.kind));
      canvas.drawRRect(rect, border);

      final tp = TextPainter(
        text: TextSpan(
          text: r.name,
          style: TextStyle(
            color: _text(r.kind),
            fontSize: size.width * 0.027,
            fontWeight: FontWeight.w600,
            height: 1.2,
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
        maxLines: 3,
        ellipsis: '…',
      )..layout(maxWidth: rect.width - 8);
      tp.paint(
        canvas,
        Offset(rect.left + (rect.width - tp.width) / 2,
            rect.top + (rect.height - tp.height) / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _VenuePainter old) => old.scheme != scheme;
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final items = <(String, Color)>[
      ('Aula', scheme.primaryContainer),
      ('Workshop', scheme.secondaryContainer),
      ('Laboratorium', scheme.tertiaryContainer),
      ('Fasilitas', scheme.surfaceContainerHigh),
      ('Registrasi', scheme.inversePrimary),
    ];
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 14,
      runSpacing: 4,
      children: [
        for (final (label, color) in items)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                  border: Border.all(color: scheme.outline),
                ),
              ),
              const SizedBox(width: 4),
              Text(label, style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
      ],
    );
  }
}
