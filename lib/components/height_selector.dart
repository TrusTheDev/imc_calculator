import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  const HeightSelector({super.key});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  double height = 170; //altura inicial
  
  @override
  Widget build(BuildContext context) {
    int shortheight = height.toInt();
    return Column(
      children: [
        Text("ALTURA", style: TextStyles.bodyText,),
        Text("$shortheight cm", style: TextStyle(
          color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold
        )),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            valueIndicatorTextStyle: const TextStyle(
              color: Colors.black,
            )
          ),
          child: Slider(value: height, onChanged: (value){
            setState(() {
              height = value;
            });
          },
          min: 150,
          max: 220,
          divisions: 70,
          activeColor: AppColors.primary,
          label: "$shortheight",
          ),
        )
      ],
    );
  }
}