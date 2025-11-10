import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/common/theme/app_theme.dart';
import 'app/features/home/views/landing_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Account Manager',
        theme: AppTheme.getTheme(),
        home: LandingPage());
  }
}
