import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class MetaLogo extends StatelessWidget {
  const MetaLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.all_inclusive, color: AppColors.blue, size: 30),
        SizedBox(width: 6),
        Text(
          'Meta',
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w500,
            color: AppColors.blue,
          ),
        ),
      ],
    );
  }
}