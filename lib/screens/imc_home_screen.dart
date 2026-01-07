import 'package:flutter/material.dart';
import 'package:imc_calculator/components/gender_selector.dart';
import 'package:imc_calculator/components/height_selector.dart';
import 'package:imc_calculator/components/number_selector.dart';
import 'package:imc_calculator/components/send_component.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});
  @override
  State<ImcHomeScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<ImcHomeScreen> {
  @override
  Widget build(BuildContext context) {
    String? genre;
    int height;
    int weight;
    int age;
    return Column(
      children: [
        GenderSelector(),
        HeightSelector(),
        NumberSelector(),
        Spacer(),
        SendComponent(),
      ],
    );
  }
}