import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uts_pemmob2_falix/core/theme/app_theme.dart';
import 'package:uts_pemmob2_falix/presentation/pages/home_page.dart';

/// Entry point aplikasi Roast & Crumb dengan ProviderScope (Riverpod).
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  runApp(
    const ProviderScope(
      child: RoastAndCrumbApp(),
    ),
  );
}

class RoastAndCrumbApp extends StatelessWidget {
  const RoastAndCrumbApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Roast & Crumb',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
