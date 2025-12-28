import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:getwidget/components/button/gf_button.dart';
import 'package:water_therapy/features/water_intake/presentation/bloc/water_intake_bloc.dart';

class WaterIntakeButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Add Water Intake:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _DrinkSizeButton(amount: 100, label: '100ml'),
            _DrinkSizeButton(amount: 250, label: '250ml'),
            _DrinkSizeButton(amount: 500, label: '500ml'),
          ],
        ),
      ],
    );
  }
}

class _DrinkSizeButton extends StatelessWidget {
  final int amount;
  final String label;

  const _DrinkSizeButton({required this.amount, required this.label});

  @override
  Widget build(BuildContext context) {
    return GFButton(
      onPressed: () {
        context.read<WaterIntakeBloc>().add(AddWaterIntakeEvent(amount));
      },
      text: label,
      size: GFSize.MEDIUM,
    );
  }
}
