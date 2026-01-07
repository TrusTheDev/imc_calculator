import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';


class SendComponent extends StatelessWidget {
  const SendComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: (){}, 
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