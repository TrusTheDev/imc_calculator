import 'package:flutter/material.dart';
import 'package:imc_calculator/core/app_colors.dart';
import 'package:imc_calculator/core/text_styles.dart';

class GenericNumberSelector extends StatefulWidget {
  final String unity;
  final int defaultValue;
  final Function() onIncrement;
  final Function() onDecrement;

  const GenericNumberSelector({
    super.key,
    required this.unity,
    required this.defaultValue,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  State<GenericNumberSelector> createState() => _GenericNumberSelectorState();
}

class _GenericNumberSelectorState extends State<GenericNumberSelector> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(219, 121, 255, 0.773),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(widget.unity, style: TextStyles.bodyText,),
          Text(widget.defaultValue.toString(),  style: TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.bold),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: FloatingActionButton(
                  heroTag: null,
                  onPressed: widget.onDecrement, 
                  shape: CircleBorder(),
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.remove,color: Colors.black,),),
              ),
                SizedBox(width: 8,),
              FloatingActionButton(
                heroTag: null,
                onPressed: widget.onIncrement, 
                shape: CircleBorder(),
                backgroundColor: AppColors.primary,
                child: Icon(Icons.add,color: Colors.black,),),
            ],
          )
          
      
        ],
      ),
    );
  }
}