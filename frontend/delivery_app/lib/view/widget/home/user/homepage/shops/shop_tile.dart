import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class ShopTile extends StatelessWidget {
  final ShopModel shopModel;
  final void Function() onTap;
  const ShopTile({super.key, required this.onTap, required this.shopModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10, right: 5, left: 5),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 6,
      shadowColor: AppColor.shadowColor,
      clipBehavior: Clip.antiAlias,
      color: AppColor.tileColor,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(20),
                      topRight: Radius.circular(20)),
                  child:
                      shopModel.images != null && shopModel.images!.isNotEmpty
                          ? SizedBox(
                            height: 200,
                            width: Get.width,
                            child: Image.network(
                                "${AppLink.images}/${shopModel.images?[0]["path"]}",
                                fit: BoxFit.cover,
                              ),
                          )
                          : Text("hp7".tr),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          "${translateDatabase(shopModel.name, shopModel.nameAr)}",
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ),
                      Container(
                        width: Get.width,
                        margin: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          "${translateDatabase(shopModel.description, shopModel.descriptionAr)}",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: AppColor.lightGray, fontSize: 15),
                        ),
                      ),
                    ],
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
    );
  }
}
