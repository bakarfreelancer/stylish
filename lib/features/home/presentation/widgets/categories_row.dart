import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_colors.dart';

class CategoriesRow extends StatelessWidget {
  final List<CategoryItem> categories;

  const CategoriesRow({super.key, required this.categories});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),

      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: ClampingScrollPhysics(),
        itemBuilder: (context, index) {
          final category = categories[index];
          return Column(
            children: [
              Image.asset(category.image, width: 75),
              Text(
                category.name,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.darkBlue),
              ),
            ],
          );
        },
        separatorBuilder: (_, _) => SizedBox(width: 12),
        itemCount: categories.length,
      ),
    );
  }
}

class CategoryItem {
  final String name;
  final String image;
  CategoryItem({required this.name, required this.image});
}
