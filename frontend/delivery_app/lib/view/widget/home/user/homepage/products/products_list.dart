import 'package:flutter/widgets.dart';
import 'package:frontend/data/model/product_model.dart';
import 'package:frontend/view/widget/home/user/homepage/products/product_tile.dart';

class ProductsList extends StatelessWidget {
  final List<ProductModel> productsList;
  const ProductsList({super.key, required this.productsList});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        shrinkWrap: true,
        mainAxisSpacing: 7,
        crossAxisSpacing: 7,
        childAspectRatio: 0.65,
        children: List.generate(
          productsList.length,
          (index) {
            return ProductTile(
              productModel: productsList[index],
            );
          },
        ));
  }
}
