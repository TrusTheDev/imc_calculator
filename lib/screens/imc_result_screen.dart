import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';
import 'package:imc_calculator/screens/imc_home_screen.dart';

class ImcResultScreen extends StatelessWidget {
  const ImcResultScreen({super.key,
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



    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Resultado"),
        backgroundColor: AppColors.primary,
      ),
      body: bodyResult(context)
    );
  }

  Padding bodyResult(BuildContext context) {
    double fixedHeight = height/100;
    double imcResult = weight/(fixedHeight*fixedHeight);
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: 
      [
        Text("Tu resultado", style: TextStyle(
          fontSize: 38,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        )),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 32, bottom: 32, left: 16, right: 16),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.backgroundComponent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("${getTextByImc(imcResult)}", style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: getColobrByImc(imcResult) ),),
                  Text("${imcResult.toStringAsFixed(2)}" ,style: TextStyle(fontSize: 56, color: Colors.white, fontWeight:  FontWeight.bold),),
                  Text("${getImcRange(imcResult)}",style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Colors.white )),
                ],
              ),
            ),
          ),
        ),
      Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (){
            Navigator.pop(context);
          }, 
          style: ButtonStyle(
          shape: WidgetStateProperty.all(RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          )),
          backgroundColor: WidgetStateProperty.all(AppColors.primary)
        ), 
        child: Text("Finalizar", selectionColor: Colors.black,))),
        ),
      ],
      ),
    );
  }
  
  Color getColobrByImc(double imcResult) {
    return switch(imcResult){
      < 18.5 => Colors.blue,
      < 24.9 => Colors.green,
      < 29.99 => Colors.orange,
      _ => Colors.red
    };
  }

  String getTextByImc(double imcResult){
    return switch(imcResult){
      < 18.5 => "Imc bueno",
      < 24.9 => "Imc normal",
      < 29.99 => "Imc por encima de normal",
      _ => "Imc malo"
    };
  }
  
    String getImcRange(double imcResult){
    return switch(imcResult){
      < 29.99 => "Imc dentro del rango saludable",
      _ => "Imc por fuera del rango saludable"
    };
  }
}