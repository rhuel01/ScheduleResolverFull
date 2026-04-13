import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'providers/schedule_provider.dart';
import 'services/ai_schedule_service.dart';
import 'screens/dashboard_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ScheduleProvider()),
        ChangeNotifierProvider(create: (_) => AiScheduleService()),
      ],
      child: const ScheduleResolverApp(),
    ),
  );
}

class ScheduleResolverApp extends StatelessWidget {
  const ScheduleResolverApp({super.key});

  @override
  Widget build(BuildContext context) {
    const mochaPrimary = Color(0xFF6F4E37);
    const mochaBackground = Color(0xFFFFF8F0);
    const mochaAccent = Color(0xFFC19A6B);

    return MaterialApp(
      title: 'Schedule Resolver',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mochaPrimary,
          primary: mochaPrimary,
          onPrimary: Colors.white,
          secondary: mochaAccent,
          onSecondary: Colors.white,
          surface: Colors.white,
          background: mochaBackground,
        ),
        scaffoldBackgroundColor: mochaBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: mochaPrimary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: const CardThemeData(
          elevation: 2,
          color: Colors.white,
          margin: EdgeInsets.all(0),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: mochaPrimary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme).apply(
          bodyColor: const Color(0xFF3C2A21),
          displayColor: const Color(0xFF3C2A21),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}
