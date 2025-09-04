import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'providers/course_provider.dart';
import 'providers/student_provider.dart';
import 'providers/quiz_provider.dart';
import 'providers/certificate_provider.dart';
import 'providers/activity_provider.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const GAFLecturerPortal());
}

class GAFLecturerPortal extends StatelessWidget {
  const GAFLecturerPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CourseProvider()..initializeSampleData(),
        ),
        ChangeNotifierProvider(
          create: (_) => StudentProvider()..initializeSampleData(),
        ),
        ChangeNotifierProvider(
          create: (_) => QuizProvider()..initializeSampleData(),
        ),
        ChangeNotifierProvider(
          create: (_) => CertificateProvider()..initializeSampleData(),
        ),
        ChangeNotifierProvider(
          create: (_) => ActivityProvider()..initializeSampleData(),
        ),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812), // iPhone X design size
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => MaterialApp(
          title: 'GAF LMS - Lecturer Portal',
          theme: ArmyTheme.lightTheme,
          darkTheme: ArmyTheme.darkTheme,
          themeMode: ThemeMode.light, // Default to light mode
          debugShowCheckedModeBanner: false,
          builder: (context, child) => ResponsiveBreakpoints.builder(
            child: child!,
            breakpoints: [
              const Breakpoint(start: 0, end: 450, name: MOBILE),
              const Breakpoint(start: 451, end: 800, name: TABLET),
              const Breakpoint(start: 801, end: 1920, name: DESKTOP),
              const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
            ],
          ),
          home: const LoginScreen(),
        ),
      ),
    );
  }
}
