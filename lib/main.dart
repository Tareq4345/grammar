import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grammar_test/core/routes/app_routes.dart';
import 'package:grammar_test/core/themes/app_color.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ProviderScope(
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Grammix',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColor.whitColor,
        appBarTheme: AppBarThemeData(
          backgroundColor: AppColor.whitColor,
          scrolledUnderElevation: 0,
          elevation: 0,
          iconTheme: IconThemeData(
            color: AppColor.textColorColor,
          ),
        ),
      ),
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
