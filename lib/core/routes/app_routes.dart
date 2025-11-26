import 'package:flutter/material.dart';
import 'package:grammar_test/features/auth/view/pages/sign_in_page.dart';
import 'package:grammar_test/features/auth/view/pages/sign_up_page.dart';
import 'package:grammar_test/features/home/view/page/home_page.dart';
import 'package:grammar_test/features/splash/splash_screen.dart';
import 'package:grammar_test/features/detail/view/pages/topic_page.dart';

class AppRoutes {
  // 🔹 Route names
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String topic = '/topic';
  static const String quiz = '/quiz';
  static const String result = '/result';

  /// 🔹 Route generator with transitions
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _fadeRoute(const SplashScreen(), settings);
      case login:
        return _slideFromRight(const SignInPage(), settings);
      case signup:
        return _slideFromRight(const SignUpPage(), settings);
      case home:
        return _fadeRoute(const HomePage(), settings);
      case topic:
        final title = settings.arguments as String?;
        if (title == null) {
          return _errorRoute('❌ Missing topic title argument');
        }
        return _slideFromRight(TopicPage(title: title), settings);
      // case quiz:
      //   return _fadeRoute(const QuizPage(), settings);
      // case result:
      //   return _fadeRoute(const ResultPage(), settings);
      default:
        return _errorRoute('❌ No route defined for ${settings.name}');
    }
  }

  // 🔹 Fade transition
  static PageRouteBuilder _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
        settings: settings,
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(0.0, 1.0);
          const end = Offset.zero;
          const curve = Curves.ease;

          final tween = Tween(begin: begin, end: end);
          final curvedAnimation =
              CurvedAnimation(parent: animation, curve: curve);

          return SlideTransition(
            position: tween.animate(curvedAnimation),
            child: child,
          );
        });
  }

  // 🔹 Slide from right
  static PageRouteBuilder _slideFromRight(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        final offsetAnimation = Tween(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(animation);
        return SlideTransition(position: offsetAnimation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  // 🔹 Slide from bottom
 

  // 🔹 Error fallback route
  static MaterialPageRoute _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Route Error')),
        body: Center(
          child: Text(
            message,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.redAccent,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
