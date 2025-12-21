import '../../core/constants/sport_types.dart';

/// Rapor modeli
class Report {
  final String id;
  final String reporterId;
  final String? reportedUserId;
  final String? reportedEventId;
  final ReportReason reason;
  final String? details;
  final DateTime timestamp;
  final ReportStatus status;

  const Report({
    required this.id,
    required this.reporterId,
    this.reportedUserId,
    this.reportedEventId,
    required this.reason,
    this.details,
    required this.timestamp,
    this.status = ReportStatus.pending,
  });

  Report copyWith({
    String? id,
    String? reporterId,
    String? reportedUserId,
    String? reportedEventId,
    ReportReason? reason,
    String? details,
    DateTime? timestamp,
    ReportStatus? status,
  }) {
    return Report(
      id: id ?? this.id,
      reporterId: reporterId ?? this.reporterId,
      reportedUserId: reportedUserId ?? this.reportedUserId,
      reportedEventId: reportedEventId ?? this.reportedEventId,
      reason: reason ?? this.reason,
      details: details ?? this.details,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'reporterId': reporterId,
    'reportedUserId': reportedUserId,
    'reportedEventId': reportedEventId,
    'reason': reason.name,
    'details': details,
    'timestamp': timestamp.toIso8601String(),
    'status': status.name,
  };

  factory Report.fromJson(Map<String, dynamic> json) => Report(
    id: json['id'],
    reporterId: json['reporterId'],
    reportedUserId: json['reportedUserId'],
    reportedEventId: json['reportedEventId'],
    reason: ReportReason.values.firstWhere((e) => e.name == json['reason']),
    details: json['details'],
    timestamp: DateTime.parse(json['timestamp']),
    status: ReportStatus.values.firstWhere((e) => e.name == json['status']),
  );
}

/// Rapor durumu
enum ReportStatus {
  pending('Beklemede'),
  reviewed('İncelendi'),
  resolved('Çözüldü'),
  dismissed('Reddedildi');

  final String displayName;

  const ReportStatus(this.displayName);
}
