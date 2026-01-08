import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  const HeightSelector({
    super.key,
    required this.unity,
    required this.value,
    required this.measure,
    required this.setHeight,});

  final String unity;
  final double value;
  final String measure;
  final Function setHeight;

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  //altura inicial
  
  @override
  Widget build(BuildContext context) {
    String unity = widget.unity;
    String measure = widget.measure;
    double doubleValue = widget.value; 
    int shortheight = doubleValue.toInt();

    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Column(
          children: [
            Text("$unity", style: TextStyles.bodyText,),
            Text("$shortheight $measure", style: TextStyle(
              color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold
            )),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                valueIndicatorTextStyle: const TextStyle(
                  color: Colors.black,
                )
              ),
              child: Slider(value: doubleValue, onChanged: (value){widget.setHeight(value);},
              min: 150,
              max: 220,
              divisions: 70,
              activeColor: AppColors.primary,
              label: "$shortheight",
              ),
            )
          ],
        ),
      ),
    );
  }
}