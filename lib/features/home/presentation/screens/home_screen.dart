import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_sizes.dart';
import 'package:stylish/features/home/presentation/widgets/categories_row.dart';
import 'package:stylish/shared/widgets/appbar_custom.dart';
import 'package:stylish/shared/widgets/deal_card.dart';
import 'package:stylish/shared/widgets/inputs/searchbar_widget.dart';
import 'package:stylish/shared/widgets/product_card.dart';
import 'package:stylish/shared/widgets/title_and_filters.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<CategoryItem> categories = [
    CategoryItem(name: "Beauty", image: 'assets/images/beauty.png'),
    CategoryItem(name: "Fashion", image: 'assets/images/fashion.png'),
    CategoryItem(name: "Kids", image: 'assets/images/kids.png'),
    CategoryItem(name: "Mens", image: 'assets/images/mens.png'),
    CategoryItem(name: "Womens", image: 'assets/images/womens.png'),
    CategoryItem(name: "Cloths", image: 'assets/images/kids.png'),
    CategoryItem(name: "Leux", image: 'assets/images/fashion.png'),
    CategoryItem(name: "Gifts", image: 'assets/images/gifts.png'),
    CategoryItem(name: "Other", image: 'assets/images/fashion.png'),
  ];

  final List<Product> products = [
    Product(
      title: "Women Printed Kurta",
      description: "Neque porro quisquam est qui dolorem ipsum quia",
      price: 1500,
      oldPrice: 2971,
      rating: 4.5,
      noOfReviews: 205,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        padding: EdgeInsets.all(AppSizes.sm),
        child: Column(
          spacing: AppSizes.md,
          children: [
            CustomSearchBar(),
            TitleAndFilters(title: "All Featured"),
            CategoriesRow(categories: categories),
            DealCard(),
            Row(
              children: [
                Expanded(child: ProductCard(product: products[0])),
                Expanded(child: ProductCard(product: products[0])),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
