import 'package:flutter/material.dart';
import '../models/bus_line.dart';
import '../services/api_service.dart';
import '../widgets/section_app_bar.dart';

class BusLinesScreen extends StatefulWidget {
  const BusLinesScreen({super.key});

  @override
  State<BusLinesScreen> createState() => _BusLinesScreenState();
}

class _BusLinesScreenState extends State<BusLinesScreen> {
  final _api = ApiService();
  late Future<List<TransitRoute>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getTransitRoutes();
  }

  void _refresh() => setState(() => _future = _api.getTransitRoutes());

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: sectionAppBar(
      context,
      'Otobüs Saatleri',
      actions: [
        IconButton(
          tooltip: 'Yenile',
          icon: const Icon(Icons.refresh_rounded),
          onPressed: _refresh,
        ),
      ],
    ),
    body: FutureBuilder<List<TransitRoute>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return _TransitState(
            icon: Icons.cloud_off_rounded,
            title: 'Sefer saatleri yüklenemedi',
            message: snapshot.error.toString().replaceFirst('Exception: ', ''),
            onRetry: _refresh,
          );
        }
        final routes = snapshot.data ?? const <TransitRoute>[];
        if (routes.isEmpty) {
          return _TransitState(
            icon: Icons.directions_bus_outlined,
            title: 'Hat bulunamadı',
            message: 'Bandırma Ulaşım şu anda sefer bilgisi yayınlamıyor.',
            onRetry: _refresh,
          );
        }
        return RefreshIndicator(
          onRefresh: () async => _refresh(),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF092F4F), Color(0xFF087EBA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.directions_bus_rounded,
                      color: Color(0xFF7DE3F2),
                      size: 30,
                    ),
                    SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Bandırma şehir içi hatları',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Güncel kalkış saatleri ve güzergâhlar',
                            style: TextStyle(
                              color: Color(0xFFD6ECF7),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ...routes.map(
                (route) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _TransitRouteCard(route: route),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text(
                  'Kaynak: Bandırma Ulaşım · Veriler düzenli aralıklarla güncellenir.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Color(0xFF71869A)),
                ),
              ),
            ],
          ),
        );
      },
    ),
  );
}

class _TransitRouteCard extends StatelessWidget {
  final TransitRoute route;
  const _TransitRouteCard({required this.route});

  @override
  Widget build(BuildContext context) => Card(
    child: ExpansionTile(
      tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      leading: Container(
        width: 48,
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFE2F2FB),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          route.lineNumber,
          style: const TextStyle(
            color: Color(0xFF075E91),
            fontWeight: FontWeight.w900,
            fontSize: 16,
          ),
        ),
      ),
      title: Text(
        route.name,
        style: const TextStyle(
          fontWeight: FontWeight.w800,
          color: Color(0xFF123B5A),
        ),
      ),
      subtitle: Text(
        '${route.schedules.length} tarife bilgisi',
        style: const TextStyle(color: Color(0xFF71869A)),
      ),
      children:
          route.schedules.isEmpty
              ? [const ListTile(title: Text('Bu hat için sefer bilgisi yok.'))]
              : route.schedules
                  .map((group) => _DepartureGroupTile(group: group))
                  .toList(),
    ),
  );
}

class _DepartureGroupTile extends StatelessWidget {
  final TransitDepartureGroup group;
  const _DepartureGroupTile({required this.group});

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 8),
    padding: const EdgeInsets.all(13),
    decoration: BoxDecoration(
      color: const Color(0xFFF1F7FB),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.schedule_rounded,
              size: 17,
              color: Color(0xFF087EBA),
            ),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                group.dayType,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF123B5A),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          group.direction,
          style: const TextStyle(fontSize: 12, color: Color(0xFF667D8D)),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 7,
          runSpacing: 7,
          children:
              group.times
                  .map(
                    (time) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        time,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF075E91),
                          fontSize: 12,
                        ),
                      ),
                    ),
                  )
                  .toList(),
        ),
      ],
    ),
  );
}

class _TransitState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final VoidCallback onRetry;
  const _TransitState({
    required this.icon,
    required this.title,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 54, color: const Color(0xFF6592AD)),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: Color(0xFF123B5A),
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF71869A)),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Yeniden dene'),
          ),
        ],
      ),
    ),
  );
}
