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

  String? genre;
  double height = 160;
  int weight = 90;
  int age = 21;

class _MyWidgetState extends State<ImcHomeScreen> {
  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        GenderSelector(genre: genre, menSelected: (){setState(() {genre = "Hombre";});}, womSelected: (){setState(() {genre = "Mujer";});},),
        HeightSelector(unity: "ALTURA", value: height, measure: "cm", setHeight: (value){setState(() {height = value;});},),
        NumberSelector(age: age, weight: weight, returnWeight: (value){setState(() {weight = value;});}, returnAge: (value){setState(() {age = value;});}),
        Spacer(),
        if (genre != null)SendComponent(height: height,age: age,genre: genre!,weight: weight,),
      ],
    );
  }
}