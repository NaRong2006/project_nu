import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get_x/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_nu/auth/login_page.dart';
import 'package:project_nu/layout/main_page.dart';
import 'package:project_nu/welcome_app/get_start.dart';
import 'package:project_nu/welcome_app/index.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.white),
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: MainPage(),
    );
  }
}
