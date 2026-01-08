import 'package:flutter/material.dart';
import 'package:imc_calculator/core/generic_number_selector.dart';

class NumberSelector extends StatefulWidget {
  const NumberSelector({super.key,
  required this.age,
  required this.weight,
  required this.returnWeight,
  required this.returnAge,});
  final int age;
  final int weight;
  final Function returnWeight;
  final Function returnAge;

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  @override
  Widget build(BuildContext context) {
  int selectedAge = widget.age;
  int selectedWeight = widget.weight;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: GenericNumberSelector(
              unity: "Peso",
              defaultValue: selectedWeight,
              onIncrement: () {
                setState(() {
                  selectedWeight++;
                  widget.returnWeight(selectedWeight);
                });
              },
              onDecrement: () {
                setState(() {
                  selectedWeight--;
                  widget.returnWeight(selectedWeight);
                });
              },
            ),
          ),
          SizedBox(width: 16),
          Expanded(
             child: GenericNumberSelector(
              unity: "Edad",
              defaultValue: selectedAge,
              onIncrement: () {
                setState(() {
                  selectedAge++;
                  widget.returnAge(selectedAge);
                });
              },
              onDecrement: () {
                setState(() {
                  selectedAge--;
                  widget.returnAge(selectedAge);
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
