import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatefulWidget {
  final AuthService authService;
  const HomeScreen({super.key, required this.authService});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _shortcuts = [
    (Icons.newspaper_rounded, 'Yerel haberler', '/news', Color(0xFFDCEFFF)),
    (
      Icons.directions_bus_rounded,
      'Otobüs saatleri',
      '/bus-lines',
      Color(0xFFDDF3FA),
    ),
    (
      Icons.local_pharmacy_rounded,
      'Nöbetçi eczane',
      '/pharmacies',
      Color(0xFFE2EDFF),
    ),
    (
      Icons.emergency_rounded,
      'Acil numaralar',
      '/emergency',
      Color(0xFFDDF0FA),
    ),
    (Icons.cloud_rounded, 'Hava durumu', '/weather', Color(0xFFDCEFFF)),
    (Icons.vibration_rounded, 'Depremler', '/earthquakes', Color(0xFFE3EBFF)),
  ];

  @override
  Widget build(BuildContext context) {
    final authService = widget.authService;
    return Scaffold(
      backgroundColor: const Color(0xFFEDF4FA),
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/bandirma_cepte_icon.png',
                width: 38,
                height: 38,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Bandırma Cepte',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF092F4F),
        foregroundColor: Colors.white,
        actions: [
          if (authService.isLoggedIn)
            PopupMenuButton<String>(
              icon: const Icon(Icons.account_circle_outlined),
              onSelected: (value) async {
                if (value == 'logout') {
                  try {
                    await authService.logout();
                    if (!context.mounted) return;
                    setState(() {});
                    context.go('/');
                  } catch (error) {
                    if (!context.mounted) return;
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Oturum kapatıldı ancak kayıtlı oturum temizlenemedi: $error',
                        ),
                      ),
                    );
                  }
                }
              },
              itemBuilder:
                  (_) => [
                    PopupMenuItem(
                      enabled: false,
                      child: Text(
                        '${authService.current?.username} (${authService.current?.role})',
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'logout',
                      child: Text('Çıkış Yap'),
                    ),
                  ],
            )
          else
            PopupMenuButton<String>(
              tooltip: 'Oturum aç',
              icon: const Icon(Icons.login_rounded),
              onSelected: (value) => context.push(value),
              itemBuilder:
                  (_) => const [
                    PopupMenuItem(
                      value: '/login',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(Icons.person_outline),
                        title: Text('Giriş yap'),
                      ),
                    ),
                  ],
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 30),
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF082F50),
                  Color(0xFF075E91),
                  Color(0xFF138DB4),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: Color(0x332D77A8),
                  blurRadius: 26,
                  offset: Offset(0, 12),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Stack(
                children: [
                  Positioned(
                    top: -64,
                    right: -36,
                    child: Container(
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0x3379DDF3), width: 24),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 54,
                              height: 54,
                              decoration: BoxDecoration(
                                color: Color(0xFF36B9D5),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: const Icon(
                                Icons.waves_rounded,
                                color: Color(0xFF082F50),
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 14),
                            const Expanded(
                              child: Text(
                                'BANDIRMA · BALIKESİR\nŞEHRİNİ KEŞFET',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  letterSpacing: 1,
                                  fontWeight: FontWeight.w800,
                                  height: 1.45,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Bandırma\nhep yanında.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 31,
                            height: 1.12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Bandırma’ya dair güncel bilgiye kolayca ulaşın.',
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: .84),
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 17),
                        FilledButton.icon(
                          onPressed: () => context.go('/news'),
                          icon: const Icon(Icons.explore_rounded, size: 19),
                          label: const Text('Şehri keşfet'),
                          style: FilledButton.styleFrom(
                            backgroundColor: const Color(0xFFB8F0F1),
                            foregroundColor: const Color(0xFF083B5B),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 17,
                              vertical: 12,
                            ),
                            shape: const StadiumBorder(),
                          ),
                        ),
                        if (authService.isAdmin) ...[
                          const SizedBox(height: 14),
                          const Chip(
                            avatar: Icon(Icons.admin_panel_settings, size: 18),
                            label: Text('Yönetici oturumu açık'),
                          ),
                          const SizedBox(height: 8),
                          OutlinedButton.icon(
                            onPressed: () => context.push('/admin'),
                            icon: const Icon(Icons.admin_panel_settings),
                            label: const Text('Yönetim panelini aç'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Colors.white70),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 28),
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Şehrinde neler oluyor?',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF123B5A),
                  ),
                ),
              ),
              Icon(Icons.grid_view_rounded, color: Color(0xFF188AB5)),
            ],
          ),
          const SizedBox(height: 5),
          const Text(
            'Günlük bilgilere kolayca ulaş.',
            style: TextStyle(color: Color(0xFF71869A)),
          ),
          const SizedBox(height: 15),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _shortcuts.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.06,
            ),
            itemBuilder: (context, index) {
              final item = _shortcuts[index];
              return Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                elevation: 2,
                shadowColor: const Color(0x140B4D78),
                child: InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: () => context.go(item.$3),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      children: [
                        Positioned(
                          right: -23,
                          top: -25,
                          child: Container(
                            width: 96,
                            height: 96,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: item.$4.withValues(alpha: .72),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: 49,
                                height: 49,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [item.$4, Colors.white],
                                  ),
                                  borderRadius: BorderRadius.circular(17),
                                ),
                                child: Icon(
                                  item.$1,
                                  color: const Color(0xFF087EBA),
                                  size: 25,
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.$2,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 14,
                                        color: Color(0xFF123B5A),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEAF5FC),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.arrow_forward_rounded,
                                      size: 15,
                                      color: Color(0xFF087EBA),
                                    ),
                                  ),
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
        ],
      ),
    );
  }
}
