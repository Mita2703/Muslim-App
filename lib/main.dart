import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_theme.dart';
import 'viewmodels/prayer_viewmodel.dart';
import 'viewmodels/quran_viewmodel.dart';
import 'viewmodels/tasbih_viewmodel.dart';
import 'viewmodels/kiblat_viewmodel.dart';
import 'viewmodels/suasana_hati_viewmodel.dart';
import 'viewmodels/ai_assistant_viewmodel.dart';
import 'viewmodels/doa_viewmodel.dart';
import 'services/gemini_services.dart';
import 'views/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set status bar style
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  runApp(const ApplicationMuslim());
}

class ApplicationMuslim extends StatelessWidget {
  const ApplicationMuslim({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PrayerViewModel()),
        ChangeNotifierProvider(create: (_) => QuranViewModel()),
        ChangeNotifierProvider(create: (_) => TasbihViewModel()),
        ChangeNotifierProvider(create: (_) => KiblatViewModel()),
        ChangeNotifierProvider(create: (_) => SuasanaHatiViewModel()),
        Provider(
          create: (_) => GeminiService('AIzaSyBvDoT2SQDZJWkZHmsheg40lGoE4RubGyg'),
        ),
        ChangeNotifierProvider(
          create: (context) => AIAssistantViewModel(context.read<GeminiService>()),
        ),
        ChangeNotifierProvider(create: (_) => DoaViewModel()),
      ],
      child: MaterialApp(
        title: 'Application Muslim',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
      ),
    );
  }
}
