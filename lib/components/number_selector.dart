import 'package:flutter/material.dart';
import 'package:imc_calculator/core/generic_number_selector.dart';

class NumberSelector extends StatefulWidget {
  const NumberSelector({super.key});

  @override
  State<NumberSelector> createState() => _NumberSelectorState();
}

class _NumberSelectorState extends State<NumberSelector> {
  int selectedAge = 30;
  int selectedWeight = 90;

  @override
  Widget build(BuildContext context) {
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
                });
              },
              onDecrement: () {
                setState(() {
                  selectedWeight--;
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
                });
              },
              onDecrement: () {
                setState(() {
                  selectedAge--;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
