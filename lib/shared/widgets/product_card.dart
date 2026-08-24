import 'package:flutter/material.dart';
import 'package:stylish/core/constants/app_constants.dart';
import 'package:stylish/shared/widgets/rating_stars.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final double? imageHeight;
  const ProductCard({super.key, required this.product, this.imageHeight});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(6),
              topRight: Radius.circular(6),
            ),
            child: Image.asset(
              width: double.infinity,
              height: imageHeight,
              'assets/images/product-img.png',
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(12, 12, 12, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    product.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight(500),
                    ),
                  ),
                ),
                if (product.description != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Text(
                      product.description!,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                Text(
                  "${AppConstants.currencySymbol} ${product.price}",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight(500),
                  ),
                ),
                if (product.oldPrice != null)
                  Row(
                    spacing: 8,
                    children: [
                      Text(
                        "${AppConstants.currencySymbol} ${product.oldPrice}",
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      Text(
                        "${product.getDiscountPrecentage()} %Off",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                if (product.rating != null && product.noOfReviews != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Row(
                      spacing: 4,

                      children: [
                        RatingStars(rating: 2.9),
                        Text(
                          (product.noOfReviews.toString()),
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Product {
  final String title;
  final String? description;
  final double price;
  final double? oldPrice;
  final double? rating;
  final int? noOfReviews;

  Product({
    required this.title,
    this.description,
    required this.price,
    this.oldPrice,
    this.rating,
    this.noOfReviews,
  });
  double getDiscountPrecentage() {
    return oldPrice != null
        ? double.parse(
            (((oldPrice! - price) / oldPrice!) * 100).toStringAsFixed(2),
          )
        : 0;
  }
}
