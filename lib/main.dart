import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screen/chat_screen.dart';

import 'config/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp();

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return MaterialApp(
      title: "SI/NO",
      debugShowCheckedModeBanner: false,
      theme: AppTheme(themePosition: 6).theme(),
      home: ChatScreen(),
    );
  }
}
