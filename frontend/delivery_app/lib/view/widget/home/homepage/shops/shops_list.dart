import 'package:flutter/material.dart';
import 'package:frontend/view/widget/home/homepage/shops/shop_tile.dart';

class ShopsList extends StatelessWidget{
  final List shops;
  final void Function() onTap;
  const ShopsList({super.key, required this.shops, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(shops.length, (index) {
                return ShopTile(
                  title: "${shops}/${shops[index]["image"]}", 
                  image: "${shops[index]["name"]}",
                  onTap: onTap,
                );
              }
            )
      ],
    );
  }
}