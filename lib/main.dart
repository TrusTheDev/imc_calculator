import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/screens/imc_home_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});


  @override
  Widget build(BuildContext context) {
    var selectedIndex = 0;

    Widget page;
    switch (selectedIndex){
      case 0:
        page = ImcHomeScreen();
      default:
        throw UnimplementedError('no widget for $selectedIndex');
    }



    return MaterialApp(
      
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.black,
          title: Text("Imc calculator"),),
        backgroundColor: AppColors.background,
        body: page,
      ),
    );
  }
}
