import 'package:examen_1/core/app_theme.dart';
import 'package:examen_1/screens/home_screen.dart';
import 'package:examen_1/service/shared_preferences.dart';
import 'package:examen_1/utils/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesService.init();

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Directorio API',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeProvider.themeMode,
      home: const HomeScreen(),
    );
  }
}