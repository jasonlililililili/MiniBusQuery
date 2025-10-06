class EtaInfo {
  final int etaSeq;
  final int diff; // minutes
  final DateTime timestamp;
  final String? remarksTc;
  final String? remarksEn;

  EtaInfo({
    required this.etaSeq,
    required this.diff,
    required this.timestamp,
    this.remarksTc,
    this.remarksEn,
  });

  factory EtaInfo.fromJson(Map<String, dynamic> json) {
    return EtaInfo(
      etaSeq: json['eta_seq'] as int,
      diff: json['diff'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
      remarksTc: json['remarks_tc'] as String?,
      remarksEn: json['remarks_en'] as String?,
    );
  }
}

class RouteStopEta {
  final bool enabled;
  final int stopId;
  final List<EtaInfo> eta;
  final String? descriptionTc;
  final String? descriptionEn;

  RouteStopEta({
    required this.enabled,
    required this.stopId,
    required this.eta,
    this.descriptionTc,
    this.descriptionEn,
  });

  factory RouteStopEta.fromJson(Map<String, dynamic> json) {
    return RouteStopEta(
      enabled: json['enabled'] as bool,
      stopId: json['stop_id'] as int,
      eta: json['enabled'] == true
          ? (json['eta'] as List)
              .map((e) => EtaInfo.fromJson(e as Map<String, dynamic>))
              .toList()
          : [],
      descriptionTc: json['description_tc'] as String?,
      descriptionEn: json['description_en'] as String?,
    );
  }
}
