import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ConnectlyApp());
}

class ConnectlyApp extends StatelessWidget {
  const ConnectlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Connectly',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: const Color(0xFFF2F4FA),
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF5B6CFF),
            ),
          ),
          home: const HomeScreen(),
        );
      },
    );
  }
}