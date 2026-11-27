/// Data aksi: tiket yang bisa dicentang "sudah hadir".
class Ticket {
  const Ticket({
    required this.id,
    required this.eventId,
    required this.eventTitle,
    required this.venue,
    required this.eventDate,
    required this.ticketType,
    required this.code,
    required this.isAttended,
  });

  final String id;
  final String eventId;
  final String eventTitle;
  final String venue;
  final DateTime eventDate;
  final String ticketType;
  final String code;
  final bool isAttended;

  factory Ticket.fromJson(Map<String, dynamic> json) {
    return Ticket(
      id: json['id'] as String,
      eventId: json['eventId'] as String,
      eventTitle: json['eventTitle'] as String,
      venue: json['venue'] as String,
      eventDate: DateTime.parse(json['eventDate'] as String),
      ticketType: json['ticketType'] as String,
      code: json['code'] as String,
      isAttended: json['isAttended'] as bool,
    );
  }

  /// Salin tiket dengan sebagian field diganti (model bersifat immutable).
  Ticket copyWith({
    String? id,
    String? eventId,
    String? eventTitle,
    String? venue,
    DateTime? eventDate,
    String? ticketType,
    String? code,
    bool? isAttended,
  }) {
    return Ticket(
      id: id ?? this.id,
      eventId: eventId ?? this.eventId,
      eventTitle: eventTitle ?? this.eventTitle,
      venue: venue ?? this.venue,
      eventDate: eventDate ?? this.eventDate,
      ticketType: ticketType ?? this.ticketType,
      code: code ?? this.code,
      isAttended: isAttended ?? this.isAttended,
    );
  }
}
