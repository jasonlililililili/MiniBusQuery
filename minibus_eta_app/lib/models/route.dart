class RouteDirection {
  final int routeSeq;
  final String origTc;
  final String origEn;
  final String destTc;
  final String destEn;
  final String? remarksTc;
  final String? remarksEn;

  RouteDirection({
    required this.routeSeq,
    required this.origTc,
    required this.origEn,
    required this.destTc,
    required this.destEn,
    this.remarksTc,
    this.remarksEn,
  });

  factory RouteDirection.fromJson(Map<String, dynamic> json) {
    return RouteDirection(
      routeSeq: json['route_seq'] as int,
      origTc: json['orig_tc'] as String,
      origEn: json['orig_en'] as String,
      destTc: json['dest_tc'] as String,
      destEn: json['dest_en'] as String,
      remarksTc: json['remarks_tc'] as String?,
      remarksEn: json['remarks_en'] as String?,
    );
  }
}

class RouteInfo {
  final String region;
  final String routeCode;
  final int routeId;
  final String descriptionTc;
  final String descriptionEn;
  final List<RouteDirection> directions;

  RouteInfo({
    required this.region,
    required this.routeCode,
    required this.routeId,
    required this.descriptionTc,
    required this.descriptionEn,
    required this.directions,
  });

  factory RouteInfo.fromJson(Map<String, dynamic> json) {
    return RouteInfo(
      region: json['region'] as String,
      routeCode: json['route_code'] as String,
      routeId: json['route_id'] as int,
      descriptionTc: json['description_tc'] as String,
      descriptionEn: json['description_en'] as String,
      directions: (json['directions'] as List)
          .map((d) => RouteDirection.fromJson(d as Map<String, dynamic>))
          .toList(),
    );
  }
}
