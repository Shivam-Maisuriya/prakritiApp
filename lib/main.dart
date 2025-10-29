import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_state.dart';
import 'utils/themes.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/result_screen.dart';
import 'screens/tips_screen.dart';
import 'screens/tracker_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/knowledge_screen.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService().init();
  runApp(const PrakrutiApp());
}

class PrakrutiApp extends StatelessWidget {
  const PrakrutiApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      builder: (context, _) {
        final appState = Provider.of<AppState>(context);
        return MaterialApp(
          title: 'PrakrutiApp',
          theme: appState.darkMode ? darkTheme : lightTheme,
          debugShowCheckedModeBanner: false,
          initialRoute: '/',
          routes: {
            '/': (_) => SplashScreen(),
            '/login': (_) => LoginScreen(),
            '/signup': (_) => SignupScreen(),
            '/home': (_) => HomeScreen(),
            '/quiz': (_) => QuizScreen(),
            '/result': (_) => ResultScreen(),
            '/tips': (_) => TipsScreen(prakriti: Provider.of<AppState>(context).user?.prakriti ?? ''),
            '/tracker': (_) => TrackerScreen(),
            '/profile': (_) => ProfileScreen(),
            '/knowledge': (_) => KnowledgeScreen(),
          },
        );
      },
    );
  }
}
