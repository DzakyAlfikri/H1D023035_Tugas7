import 'package:flutter/material.dart';
import 'package:simplelogin/login_page.dart';
import 'package:simplelogin/home_page.dart';
import 'package:simplelogin/about_page.dart';
import 'package:simplelogin/target_list.dart';
import 'package:simplelogin/blacklist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Debt Collector',
      theme: ThemeData(
        primarySwatch: MaterialColor(0xFF8B0000, {
          50: Color(0xFFFFEBEE),
          100: Color(0xFFFFCDD2),
          200: Color(0xFFEF9A9A),
          300: Color(0xFFE57373),
          400: Color(0xFFEF5350),
          500: Color(0xFF8B0000),
          600: Color(0xFF7B0000),
          700: Color(0xFF6B0000),
          800: Color(0xFF5B0000),
          900: Color(0xFF4B0000),
        }),
        scaffoldBackgroundColor: const Color(0xFF2E2E2E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B0000),
          foregroundColor: Colors.white,
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF424242),
          elevation: 8,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(color: Colors.white),
        ),
        fontFamily: 'Roboto',
        useMaterial3: false,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomePage(),
        '/about': (context) => const AboutPage(),
        '/target-list': (context) => const TargetListPage(),
        '/blacklist': (context) => const BlacklistPage(),
      },
    );
  }
}