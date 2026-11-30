/*
program to calculate cycling performance
allows user to select values from dropdowns and then computes the results
demonstrates the use of:
DropdownMenu
ExpansionTile
setting a theme in MaterialApp
*/

import 'package:flutter/material.dart';
import 'home.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'PedalPro',
        theme: ThemeData(
            scaffoldBackgroundColor: const Color(0xFF1C1D20),
            colorScheme: const ColorScheme.dark(
                primary: Color(0xFFA3E635),
                onSurface: Color(0xFFA3E635)
            ),
            appBarTheme: AppBarThemeData(
                centerTitle: true,
                backgroundColor: const Color(0xFF1C1D20),
                foregroundColor: const Color(0xFFA3E635)
            )
        ),
        home: Home()
    );
  }
}