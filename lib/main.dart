import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import 'dependency/binding.dart';
import 'routes/app_routes.dart';

void main(){
  WidgetsFlutterBinding.ensureInitialized();
  Dependency.init();
  runApp(const MyApp());
  //  runApp(
  //    DevicePreview(
  //      enabled: true, // <-- TURN ON DEVICE PREVIEW
  //      builder: (context) => const MyApp(),
  //     ),
  //  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      ensureScreenSize: true,
      builder: (context, child) {
        return GetMaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: _lightTheme,
          routeInformationParser: RoutePath.router.routeInformationParser,
          routerDelegate: RoutePath.router.routerDelegate,
          routeInformationProvider: RoutePath.router.routeInformationProvider,

          // REQUIRED BY DevicePreview - Chain both builders
          builder: (context, widget) {
            // First apply DevicePreview's builder
            widget = DevicePreview.appBuilder(context, widget);
            // Then apply ScreenUtil's builder if needed
            return widget;
          },
          locale: DevicePreview.locale(context),
        );
      },
    );
  }

  ThemeData get _lightTheme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF0099FF), // Match splash screen color
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: Colors.white,
    textTheme: GoogleFonts.interTextTheme(), // Default font: Inter (matches design)
  );
}
