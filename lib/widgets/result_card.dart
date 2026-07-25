import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {

  final Color color;
  final Widget child;

  const ResultCard({
    super.key,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
}
