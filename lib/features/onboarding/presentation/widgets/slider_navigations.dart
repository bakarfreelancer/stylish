import 'package:flutter/material.dart';

class SliderActiveDot extends StatelessWidget {
  const SliderActiveDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 8,
      decoration: BoxDecoration(
        color: Color(0xFF17223B),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

class SliderInActiveDot extends StatelessWidget {
  const SliderInActiveDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: Color(0x3317223B),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
