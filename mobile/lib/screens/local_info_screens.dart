import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/local_info.dart';
import '../services/api_service.dart';
import '../widgets/section_app_bar.dart';

class PharmaciesScreen extends StatefulWidget {
  const PharmaciesScreen({super.key});

  @override
  State<PharmaciesScreen> createState() => _PharmaciesScreenState();
}

class _PharmaciesScreenState extends State<PharmaciesScreen> {
  final _api = ApiService();
  late Future<List<Pharmacy>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getPharmacies();
  }

  void _refresh() {
    setState(() {
      _future = _api.getPharmacies();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFEDF4FA),
    appBar: sectionAppBar(context, 'Nöbetçi Eczaneler'),
    body: AsyncListView<Pharmacy>(
      future: _future,
      emptyMessage: 'Eczane kaydı bulunamadı.',
      emptyIcon: Icons.local_pharmacy_outlined,
      onRetry: _refresh,
      itemBuilder:
          (context, pharmacy) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    backgroundColor:
                        pharmacy.isOnCall
                            ? const Color(0xFFFFE9E9)
                            : const Color(0xFFEAF3FF),
                    child: Icon(
                      Icons.local_pharmacy_rounded,
                      color:
                          pharmacy.isOnCall
                              ? Colors.redAccent
                              : const Color(0xFF176B88),
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                pharmacy.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            if (pharmacy.isOnCall)
                              const _StatusChip(
                                label: 'NÖBETÇİ',
                                color: Colors.redAccent,
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          pharmacy.address,
                          style: const TextStyle(
                            color: Color(0xFF5B707A),
                            height: 1.35,
                          ),
                        ),
                        if (pharmacy.phone?.isNotEmpty ?? false) ...[
                          const SizedBox(height: 9),
                          Row(
                            children: [
                              const Icon(
                                Icons.phone_outlined,
                                size: 16,
                                color: Color(0xFF147D9A),
                              ),
                              const SizedBox(width: 6),
                              SelectableText(
                                pharmacy.phone!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF147D9A),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
    ),
  );
}

class EmergencyContactsScreen extends StatefulWidget {
  const EmergencyContactsScreen({super.key});

  @override
  State<EmergencyContactsScreen> createState() =>
      _EmergencyContactsScreenState();
}

class _EmergencyContactsScreenState extends State<EmergencyContactsScreen> {
  final _api = ApiService();
  late Future<List<EmergencyContact>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getEmergencyContacts();
  }

  void _refresh() {
    setState(() {
      _future = _api.getEmergencyContacts();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFEDF4FA),
    appBar: sectionAppBar(context, 'Acil Numaralar'),
    body: AsyncListView<EmergencyContact>(
      future: _future,
      emptyMessage: 'Acil numara kaydı bulunamadı.',
      emptyIcon: Icons.emergency_outlined,
      onRetry: _refresh,
      itemBuilder:
          (context, contact) => Card(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    backgroundColor: Color(0xFFFFECEC),
                    child: Icon(Icons.call_rounded, color: Colors.redAccent),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                contact.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            if (contact.category?.isNotEmpty ?? false)
                              _StatusChip(
                                label: contact.category!,
                                color: const Color(0xFF176B88),
                              ),
                          ],
                        ),
                        if (contact.description?.isNotEmpty ?? false) ...[
                          const SizedBox(height: 5),
                          Text(
                            contact.description!,
                            style: const TextStyle(
                              color: Color(0xFF5B707A),
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ],
                        const SizedBox(height: 9),
                        SelectableText(
                          contact.phoneNumber,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF147D9A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
    ),
  );
}

class EarthquakesScreen extends StatefulWidget {
  const EarthquakesScreen({super.key});

  @override
  State<EarthquakesScreen> createState() => _EarthquakesScreenState();
}

class _EarthquakesScreenState extends State<EarthquakesScreen> {
  final _api = ApiService();
  late Future<List<Earthquake>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getEarthquakes();
  }

  void _refresh() {
    setState(() {
      _future = _api.getEarthquakes();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFEDF4FA),
    appBar: sectionAppBar(
      context,
      'Son 20 Deprem',
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Center(
            child: Text('AFAD', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      ],
    ),
    body: AsyncListView<Earthquake>(
      future: _future,
      emptyMessage: 'Deprem kaydı bulunamadı.',
      emptyIcon: Icons.vibration_rounded,
      onRetry: _refresh,
      itemBuilder: (context, earthquake) {
        final strong = earthquake.magnitude >= 3.5;
        final date = DateFormat(
          'dd MMM yyyy · HH:mm',
          'tr',
        ).format(earthquake.occurrenceTime.toLocal());
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap:
                () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder:
                        (_) =>
                            EarthquakeDetailScreen(earthquakeId: earthquake.id),
                  ),
                ),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    decoration: BoxDecoration(
                      color:
                          strong
                              ? const Color(0xFFFFE9E9)
                              : const Color(0xFFEAF3FF),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          Icons.waves_rounded,
                          size: 18,
                          color:
                              strong
                                  ? Colors.redAccent
                                  : const Color(0xFF176B88),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          earthquake.magnitude.toStringAsFixed(1),
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color:
                                strong
                                    ? Colors.redAccent
                                    : const Color(0xFF176B88),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          earthquake.location,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          date,
                          style: const TextStyle(
                            color: Color(0xFF5B707A),
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              'Derinlik: ${earthquake.depth.toStringAsFixed(1)} km',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF5B707A),
                              ),
                            ),
                            if (earthquake.source?.isNotEmpty ?? false) ...[
                              const SizedBox(width: 10),
                              Flexible(
                                child: Text(
                                  earthquake.source!,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFF147D9A),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class EarthquakeDetailScreen extends StatefulWidget {
  final int earthquakeId;

  const EarthquakeDetailScreen({super.key, required this.earthquakeId});

  @override
  State<EarthquakeDetailScreen> createState() => _EarthquakeDetailScreenState();
}

class _EarthquakeDetailScreenState extends State<EarthquakeDetailScreen> {
  final _api = ApiService();
  late Future<Earthquake> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getEarthquakeById(widget.earthquakeId);
  }

  void _retry() => setState(() {
    _future = _api.getEarthquakeById(widget.earthquakeId);
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFEDF4FA),
    appBar: sectionAppBar(context, 'Deprem Ayrıntısı'),
    body: FutureBuilder<Earthquake>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError || !snapshot.hasData) {
          final message =
              snapshot.hasError
                  ? snapshot.error.toString().replaceFirst('Exception: ', '')
                  : 'Deprem kaydı bulunamadı.';
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off_rounded, size: 48),
                  const SizedBox(height: 12),
                  Text(message, textAlign: TextAlign.center),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _retry,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Yeniden dene'),
                  ),
                ],
              ),
            ),
          );
        }
        final quake = snapshot.data!;
        final date = DateFormat(
          'dd MMMM yyyy · HH:mm:ss',
          'tr',
        ).format(quake.occurrenceTime.toLocal());
        final strong = quake.magnitude >= 3.5;
        return ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Icon(
                      Icons.waves_rounded,
                      size: 42,
                      color:
                          strong ? Colors.redAccent : const Color(0xFF176B88),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quake.magnitude.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                        color:
                            strong ? Colors.redAccent : const Color(0xFF176B88),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quake.location,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  _EarthquakeDetailRow(
                    icon: Icons.schedule,
                    label: 'Tarih ve saat',
                    value: date,
                  ),
                  const Divider(height: 1, indent: 56),
                  _EarthquakeDetailRow(
                    icon: Icons.south,
                    label: 'Derinlik',
                    value: '${quake.depth.toStringAsFixed(1)} km',
                  ),
                  if (quake.source?.isNotEmpty ?? false) ...[
                    const Divider(height: 1, indent: 56),
                    _EarthquakeDetailRow(
                      icon: Icons.public,
                      label: 'Kaynak',
                      value: quake.source!,
                    ),
                  ],
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Kaynak: AFAD Deprem Dairesi Başkanlığı.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF5B707A), fontSize: 12),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _EarthquakeDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _EarthquakeDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
    child: Row(
      children: [
        Icon(icon, color: const Color(0xFF147D9A), size: 20),
        const SizedBox(width: 14),
        Expanded(
          child: Text(label, style: const TextStyle(color: Color(0xFF5B707A))),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final _api = ApiService();
  late Future<WeatherSnapshot> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getWeather();
  }

  void _refresh() {
    setState(() {
      _future = _api.getWeather();
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFEDF4FA),
    appBar: sectionAppBar(context, 'Bandırma Hava Durumu'),
    body: FutureBuilder<WeatherSnapshot>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.cloud_off_rounded,
                    size: 48,
                    color: Colors.blueGrey,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Hava durumu yüklenemedi.',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    snapshot.error.toString().replaceFirst('Exception: ', ''),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 14),
                  FilledButton.icon(
                    onPressed: _refresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Yeniden Dene'),
                  ),
                ],
              ),
            ),
          );
        }
        final weather = snapshot.data!;
        final conditionIcon = _openWeatherIcon(
          weather.weatherCode,
          isDay: weather.isDay,
        );
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF092F4F), Color(0xFF087EBA)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'BANDIRMA · BALIKESİR',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Icon(conditionIcon, size: 58, color: Colors.white),
                      const SizedBox(width: 14),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weather.temperature.round()}°',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 52,
                              height: 1,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            weather.condition,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 21),
                  Row(
                    children: [
                      Expanded(
                        child: _WeatherMetric(
                          icon: Icons.thermostat,
                          label: 'Hissedilen',
                          value: '${weather.apparentTemperature.round()}°',
                        ),
                      ),
                      Expanded(
                        child: _WeatherMetric(
                          icon: Icons.water_drop_outlined,
                          label: 'Nem',
                          value: '%${weather.humidity}',
                        ),
                      ),
                      Expanded(
                        child: _WeatherMetric(
                          icon: Icons.air_rounded,
                          label: 'Rüzgâr',
                          value: '${weather.windSpeed.round()} km/sa',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              '5 günlük tahmin',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: Color(0xFF18364B),
              ),
            ),
            const SizedBox(height: 10),
            ...weather.forecast.map((day) {
              final dayIcon = _openWeatherIcon(day.weatherCode, isDay: true);
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormat('EEEE, d MMM', 'tr').format(day.date),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              day.condition,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Color(0xFF71869A),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(dayIcon, color: const Color(0xFF087EBA)),
                      const SizedBox(width: 10),
                      Text(
                        '${day.minimum.round()}°',
                        style: const TextStyle(color: Colors.blueGrey),
                      ),
                      const SizedBox(width: 9),
                      Text(
                        '${day.maximum.round()}°',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const Padding(
              padding: EdgeInsets.only(top: 8),
              child: Text(
                'Kaynak: OpenWeather · Bandırma, Balıkesir',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blueGrey, fontSize: 11),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _WeatherMetric extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _WeatherMetric({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Icon(icon, color: Colors.white70, size: 19),
      const SizedBox(height: 4),
      Text(
        value,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w800,
        ),
      ),
      Text(label, style: const TextStyle(color: Colors.white70, fontSize: 10)),
    ],
  );
}

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;
  const _StatusChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      label,
      style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.w900),
    ),
  );
}

IconData _openWeatherIcon(int code, {required bool isDay}) {
  if (code >= 200 && code < 300) return Icons.thunderstorm_rounded;
  if (code >= 300 && code < 400) return Icons.grain_rounded;
  if (code >= 500 && code < 600) return Icons.umbrella_rounded;
  if (code >= 600 && code < 700) return Icons.ac_unit_rounded;
  if (code >= 700 && code < 800) return Icons.foggy;
  if (code == 800)
    return isDay ? Icons.wb_sunny_rounded : Icons.nightlight_round;
  if (code == 801) return Icons.cloud_queue_rounded;
  if (code >= 802) return Icons.cloud_rounded;
  return Icons.wb_cloudy_rounded;
}
