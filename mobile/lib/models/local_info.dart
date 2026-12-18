class Pharmacy {
  final int id;
  final String name;
  final String address;
  final bool isOnCall;
  final String? phone;

  const Pharmacy({
    required this.id,
    required this.name,
    required this.address,
    required this.isOnCall,
    this.phone,
  });

  factory Pharmacy.fromJson(Map<String, dynamic> json) => Pharmacy(
    id: json['id'] as int? ?? 0,
    name: json['name'] as String? ?? '',
    address: json['address'] as String? ?? '',
    isOnCall: json['isOnCall'] as bool? ?? false,
    phone: json['phone'] as String?,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'address': address,
    'isOnCall': isOnCall,
    'phone': phone,
  };
}

class EmergencyContact {
  final int id;
  final String name;
  final String phoneNumber;
  final String? category;
  final String? description;

  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phoneNumber,
    this.category,
    this.description,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        id: json['id'] as int? ?? 0,
        name: json['name'] as String? ?? '',
        phoneNumber: json['phoneNumber'] as String? ?? '',
        category: json['category'] as String?,
        description: json['description'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phoneNumber': phoneNumber,
    'category': category,
    'description': description,
  };
}

class Earthquake {
  final int id;
  final double magnitude;
  final String location;
  final double depth;
  final DateTime occurrenceTime;
  final String? source;

  const Earthquake({
    required this.id,
    required this.magnitude,
    required this.location,
    required this.depth,
    required this.occurrenceTime,
    this.source,
  });

  factory Earthquake.fromJson(Map<String, dynamic> json) => Earthquake(
    id: json['id'] as int? ?? 0,
    magnitude: (json['magnitude'] as num?)?.toDouble() ?? 0,
    location: json['location'] as String? ?? '',
    depth: (json['depth'] as num?)?.toDouble() ?? 0,
    occurrenceTime:
        DateTime.tryParse(json['occurrenceTime'] as String? ?? '') ??
        DateTime.now(),
    source: json['source'] as String?,
  );

  factory Earthquake.fromAfadJson(Map<String, dynamic> json) {
    final dateValue = json['date'] as String? ?? '';
    final utcDate =
        RegExp(r'(Z|[+-]\d{2}:?\d{2})$').hasMatch(dateValue)
            ? dateValue
            : '${dateValue}Z';
    return Earthquake(
      id: int.tryParse('${json['eventID'] ?? ''}') ?? 0,
      magnitude: double.tryParse('${json['magnitude'] ?? ''}') ?? 0,
      location: json['location'] as String? ?? '',
      depth: double.tryParse('${json['depth'] ?? ''}') ?? 0,
      occurrenceTime: DateTime.tryParse(utcDate) ?? DateTime.now().toUtc(),
      source: 'AFAD',
    );
  }
}

class DailyForecast {
  final DateTime date;
  final double minimum;
  final double maximum;
  final int weatherCode;
  final String condition;

  const DailyForecast({
    required this.date,
    required this.minimum,
    required this.maximum,
    required this.weatherCode,
    required this.condition,
  });
}

class WeatherSnapshot {
  final double temperature;
  final double apparentTemperature;
  final int humidity;
  final double windSpeed;
  final int weatherCode;
  final bool isDay;
  final String condition;
  final DateTime observedAt;
  final List<DailyForecast> forecast;

  const WeatherSnapshot({
    required this.temperature,
    required this.apparentTemperature,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
    required this.isDay,
    required this.condition,
    required this.observedAt,
    required this.forecast,
  });

  factory WeatherSnapshot.fromApiJson(
    Map<String, dynamic> current,
    List<dynamic> daily,
  ) {
    dynamic field(Map<String, dynamic> json, String camel, String pascal) =>
        json[camel] ?? json[pascal];
    return WeatherSnapshot(
      temperature:
          (field(current, 'temperature', 'Temperature') as num).toDouble(),
      apparentTemperature:
          (field(current, 'feelsLike', 'FeelsLike') as num).toDouble(),
      humidity: (field(current, 'humidity', 'Humidity') as num).round(),
      windSpeed: (field(current, 'windSpeed', 'WindSpeed') as num).toDouble(),
      weatherCode:
          (field(current, 'weatherCode', 'WeatherCode') as num).toInt(),
      isDay: field(current, 'isDay', 'IsDay') as bool? ?? true,
      condition:
          field(current, 'condition', 'Condition') as String? ?? 'Hava durumu',
      observedAt:
          DateTime.tryParse(
            field(current, 'observedAtUtc', 'ObservedAtUtc') as String? ?? '',
          )?.toLocal() ??
          DateTime.now(),
      forecast:
          daily.map((item) {
            final json = item as Map<String, dynamic>;
            return DailyForecast(
              date: DateTime.parse(field(json, 'date', 'Date') as String),
              minimum:
                  (field(json, 'minTemperature', 'MinTemperature') as num)
                      .toDouble(),
              maximum:
                  (field(json, 'maxTemperature', 'MaxTemperature') as num)
                      .toDouble(),
              weatherCode:
                  (field(json, 'weatherCode', 'WeatherCode') as num).toInt(),
              condition:
                  field(json, 'condition', 'Condition') as String? ??
                  'Hava durumu',
            );
          }).toList(),
    );
  }
}
