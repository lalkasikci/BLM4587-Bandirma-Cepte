// lib/main.dart
// Hafta 1: Uygulama giriş noktası — AuthService yüklenir, router başlatılır

import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app_router.dart';
import 'services/auth_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Türkçe tarih formatı için intl yerelleştirmesi
  await initializeDateFormatting('tr', null);

  // Uygulama başlarken depoda kayıtlı oturumu yükle
  final authService = AuthService();
  await authService.tryRestoreSession();

  runApp(BandirmaCepteApp(authService: authService));
}

class BandirmaCepteApp extends StatelessWidget {
  final AuthService authService;
  const BandirmaCepteApp({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
    final router = createRouter(authService);

    return MaterialApp.router(
      title: 'Bandırma Cepte',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1479B8),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEDF4FA),
        appBarTheme: const AppBarTheme(
          centerTitle: false,
          elevation: 0,
          backgroundColor: Color(0xFF092F4F),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFFFCFCFA),
          indicatorColor: const Color(0xFFD9EEFB),
          elevation: 0,
          height: 68,
          labelTextStyle: WidgetStateProperty.resolveWith(
            (states) => TextStyle(
              fontSize: 12,
              fontWeight:
                  states.contains(WidgetState.selected)
                      ? FontWeight.w800
                      : FontWeight.w500,
              color:
                  states.contains(WidgetState.selected)
                      ? const Color(0xFF087EBA)
                      : const Color(0xFF778A9B),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8FBFE),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFD7E4EF)),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Color(0xFFE0EAF1)),
            borderRadius: BorderRadius.all(Radius.circular(22)),
          ),
          elevation: 0,
          margin: EdgeInsets.zero,
        ),
      ),
      routerConfig: router,
    );
  }
}
