import 'package:flutter/widgets.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/home/homepage/products/product_tile.dart';

class ProductsList extends StatelessWidget {
  final List productsList;
  const ProductsList({super.key, required this.productsList});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        shrinkWrap: true,
        mainAxisSpacing: 20,
        crossAxisSpacing: 10,
        childAspectRatio: 0.6,
        children: List.generate(
          productsList.length,
          (index) {
            return ProductTile(
              name: productsList[index]["name"],
              price: productsList[index]["price"].toDouble(),
              discount: productsList[index]["discount"].toDouble(),
              image: "${AppLink.imageProduct}/${productsList[index]["image"]}",
              onTap: () {},
            );
          },
        ));
  }
}
