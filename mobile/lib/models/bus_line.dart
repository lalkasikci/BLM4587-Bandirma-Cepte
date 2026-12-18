// API'den gelen hat ve hatta bağlı kalkış bilgileri.
class BusSchedule {
  final int id;
  final String departureTime;
  final String departurePoint;
  final String arrivalPoint;
  final String dayType;

  const BusSchedule({
    required this.id,
    required this.departureTime,
    required this.departurePoint,
    required this.arrivalPoint,
    required this.dayType,
  });

  factory BusSchedule.fromJson(Map<String, dynamic> json) => BusSchedule(
    id: json['id'] as int? ?? 0,
    departureTime: json['departureTime'] as String? ?? '',
    departurePoint: json['departurePoint'] as String? ?? '',
    arrivalPoint: json['arrivalPoint'] as String? ?? '',
    dayType: json['dayType'] as String? ?? 'Her gün',
  );
}

class BusLine {
  final int id;
  final String lineNumber;
  final String route;
  final String description;
  final String scheduleCsv;
  final List<BusSchedule> schedules;

  const BusLine({
    required this.id,
    required this.lineNumber,
    required this.route,
    required this.description,
    required this.scheduleCsv,
    required this.schedules,
  });

  List<String> get scheduleList {
    if (schedules.isNotEmpty) {
      return schedules.map((schedule) => schedule.departureTime).toList();
    }
    return scheduleCsv.isEmpty
        ? []
        : scheduleCsv.split(',').map((time) => time.trim()).toList();
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'lineNumber': lineNumber,
    'route': route,
    'description': description,
    'scheduleCsv': scheduleCsv,
  };

  Map<String, dynamic> scheduleToJson(BusSchedule schedule) => {
    'id': schedule.id,
    'busLineId': id,
    'departureTime': schedule.departureTime,
    'departurePoint': schedule.departurePoint,
    'arrivalPoint': schedule.arrivalPoint,
    'dayType': schedule.dayType,
  };

  factory BusLine.fromJson(Map<String, dynamic> json) => BusLine(
    id: json['id'] as int? ?? 0,
    lineNumber: json['lineNumber'] as String? ?? '',
    route: json['route'] as String? ?? '',
    description: json['description'] as String? ?? '',
    scheduleCsv: json['scheduleCsv'] as String? ?? '',
    schedules:
        (json['schedules'] as List<dynamic>? ?? [])
            .map((item) => BusSchedule.fromJson(item as Map<String, dynamic>))
            .toList(),
  );
}

/// Live departure data supplied by the BLM4581 backend's Bandırma Ulaşım proxy.
class TransitRoute {
  final String lineNumber;
  final String name;
  final String sourceUrl;
  final List<TransitDepartureGroup> schedules;

  const TransitRoute({
    required this.lineNumber,
    required this.name,
    required this.sourceUrl,
    required this.schedules,
  });

  factory TransitRoute.fromJson(Map<String, dynamic> json) => TransitRoute(
    lineNumber: json['lineNumber'] as String? ?? '',
    name: json['name'] as String? ?? '',
    sourceUrl: json['sourceUrl'] as String? ?? '',
    schedules:
        (json['schedules'] as List<dynamic>? ?? [])
            .map(
              (item) =>
                  TransitDepartureGroup.fromJson(item as Map<String, dynamic>),
            )
            .toList(),
  );
}

class TransitDepartureGroup {
  final String dayType;
  final String direction;
  final List<String> times;

  const TransitDepartureGroup({
    required this.dayType,
    required this.direction,
    required this.times,
  });

  factory TransitDepartureGroup.fromJson(
    Map<String, dynamic> json,
  ) => TransitDepartureGroup(
    dayType: json['dayType'] as String? ?? '',
    direction: json['direction'] as String? ?? '',
    times: (json['times'] as List<dynamic>? ?? []).whereType<String>().toList(),
  );
}
