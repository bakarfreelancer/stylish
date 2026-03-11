import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/theme/app_theme.dart';

class TitleAndFilters extends StatelessWidget {
  final String title;

  const TitleAndFilters({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8,
      children: [
        Text(title, style: AppTheme.headingLargeBold),
        Spacer(),
        IconTextButton(lable: "Sort", icon: Icon(Icons.swap_vert)),
        IconTextButton(lable: "Filter", icon: Icon(Icons.filter_alt_outlined)),
      ],
    );
  }
}

class IconTextButton extends StatelessWidget {
  const IconTextButton({super.key, required this.lable, required this.icon});

  final String lable;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.heading,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),
      child: Row(children: [Text(lable), icon]),
    );
  }
}
