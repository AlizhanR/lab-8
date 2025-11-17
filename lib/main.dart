import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'home.dart';
import 'registration_page.dart';
import 'user_info_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('ru'),
        Locale('kk'),
      ],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 7 + Lab 8',
      debugShowCheckedModeBanner: false,

      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,

      initialRoute: "/home",

      routes: {
        "/home": (_) => const HomePage(),
        "/register": (_) => const RegistrationPage(),
        "/userInfo": (_) => const UserInfoPage(),
      },
    );
  }
}
