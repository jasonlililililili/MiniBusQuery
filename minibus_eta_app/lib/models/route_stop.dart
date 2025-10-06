class RouteStop {
  final int stopSeq;
  final int stopId;
  final String nameTc;
  final String nameEn;

  RouteStop({
    required this.stopSeq,
    required this.stopId,
    required this.nameTc,
    required this.nameEn,
  });

  factory RouteStop.fromJson(Map<String, dynamic> json) {
    return RouteStop(
      stopSeq: json['stop_seq'] as int,
      stopId: json['stop_id'] as int,
      nameTc: json['name_tc'] as String,
      nameEn: json['name_en'] as String,
    );
  }
}
