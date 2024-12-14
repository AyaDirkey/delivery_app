import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/custom_discount_container.dart';
import 'package:frontend/view/widget/home/homepage/cutome_product_price.dart';

class ProductTile extends StatelessWidget {
  final String name;
  final double price;
  final double discount;
  final String image;
  final void Function() onTap;
  const ProductTile(
      {super.key,
      required this.name,
      required this.price,
      required this.image,
      required this.onTap,
      required this.discount});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        children: [
          Container(
            color: AppColor.darkGray,
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: SizedBox(
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20)),
                      child: Image.asset(
                        image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Expanded(
                    flex: 1,
                    child: Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                          CutomeProductPrice(
                            price: price,
                            discount: discount,
                          )
                        ],
                      ),
                    ))
              ],
            ),
          ),
          Visibility(
            visible: discount != 0,
            child: Positioned(
                width: 60,
                height: 60,
                child: CustomDiscountContainer(
                    discountText: "%${(discount * 100).toInt()} \n OFF")),
          ),
          Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onTap,
                ),
            ))
        ],
      ),
    );
  }
}
