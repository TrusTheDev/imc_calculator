import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/screens/imc_result_screen.dart';


class SendComponent extends StatelessWidget {
  const SendComponent({super.key,
  required this.height,
  required this.age,
  required this.genre,
  required this.weight});
  
  final double height;
  final int age;
  final int weight;
  final String genre;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (){
            Navigator.push(context, 
            MaterialPageRoute(builder: (context) => (ImcResultScreen(height: height, age: age, genre: genre,weight: weight,))));
          }, 
          style: ButtonStyle(
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          )),
          backgroundColor: WidgetStateProperty.all(AppColors.primary)
        ), 
        child: Text("Calcular", selectionColor: Colors.black,))),
    );
  }
}