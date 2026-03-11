import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';
import 'package:stylish/core/constants/app_sizes.dart';
import 'package:stylish/core/theme/app_theme.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      child: SearchBar(
        hintText: "Search any Product...",
        hintStyle: WidgetStatePropertyAll(AppTheme.bodyMediumSecondary),
        leading: const Icon(Icons.search, color: AppColors.body, size: 20),
        trailing: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.mic_none, color: AppColors.body, size: 20),
          ),
        ],
        elevation: WidgetStatePropertyAll(2),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusSm),
          ),
        ),
        textStyle: WidgetStatePropertyAll(
          Theme.of(context).textTheme.bodyMedium,
        ),
        backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.focused)) {
            return Colors.white;
          }
          if (states.contains(WidgetState.hovered)) {
            return Colors.white;
          }
          return Colors.white;
        }),
      ),
    );
  }
}
