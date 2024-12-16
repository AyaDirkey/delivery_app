import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:frontend/linkapi.dart';

class ShopTile extends StatelessWidget{
  final ShopModel shopModel;
  final void Function() onTap;
  const ShopTile({super.key, required this.onTap, required this.shopModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Container(
             padding: const EdgeInsets.all(10),
              color: AppColor.darkGray,
              width: double.infinity,
              height: 300,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)
                  ),
                  child: Image.network(
                    "${AppLink.imageShops}/${shopModel.image}",
                    fit: BoxFit.cover,
                    height: 200,
                  ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Text("${shopModel.name}",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  )
                ],
              ),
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
      ),
    );
  }

}