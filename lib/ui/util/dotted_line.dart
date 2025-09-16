import 'package:flutter/material.dart';

class DottedLine extends StatelessWidget {
  final double height;
  final Color color;
  final double dotSize;
  final double spacing;

  const DottedLine({
    this.height = 40,
    this.color = Colors.grey,
    this.dotSize = 3,
    this.spacing = 2,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    int count = (height / (dotSize + spacing)).floor()+1;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        return Container(
          width: dotSize,
          height: dotSize,
          margin: EdgeInsets.only(bottom: index == count - 1 ? 0 : spacing),
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        );
      }),
    );
  }
}