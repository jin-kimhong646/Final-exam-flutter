// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key, required this.rating, });
  final double rating;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [Icon(Icons.star), Text(rating.toString())],
      ),
    );
  }
}
