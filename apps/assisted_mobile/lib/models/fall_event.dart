enum FallEventStatus {
  // Legacy storage name: registration alone does not confirm dispatch.
  alertSent,
  alertFailed,
  cancelled,
  cancellationPending,
  timedOutNoSms,
}

class FallEvent {
  final String id;
  final String? serverAlertId;
  final DateTime timestamp;
  final FallEventStatus status;
  final double? latitude;
  final double? longitude;
  final List<String> notifiedContacts; // contact names

  const FallEvent({
    required this.id,
    this.serverAlertId,
    required this.timestamp,
    required this.status,
    this.latitude,
    this.longitude,
    this.notifiedContacts = const [],
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    if (serverAlertId != null) 'serverAlertId': serverAlertId,
    'timestamp': timestamp.toIso8601String(),
    'status': status.name,
    'latitude': latitude,
    'longitude': longitude,
    'notifiedContacts': notifiedContacts,
  };

  factory FallEvent.fromJson(Map<String, dynamic> json) {
    final notifiedContacts =
        json['notifiedContacts'] as List<dynamic>? ?? const <dynamic>[];

    return FallEvent(
      id: json['id'] as String,
      serverAlertId: json['serverAlertId'] as String?,
      timestamp: DateTime.parse(json['timestamp'] as String),
      status: FallEventStatus.values.byName(json['status'] as String),
      latitude: json['latitude'] as double?,
      longitude: json['longitude'] as double?,
      notifiedContacts: List<String>.from(notifiedContacts),
    );
  }
}
