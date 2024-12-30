import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/translate_database.dart';
import 'package:frontend/data/model/shop_model.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get.dart';

class ShopTile extends StatelessWidget{
  final ShopModel shopModel;
  final void Function() onTap;
  const ShopTile({super.key, required this.onTap, required this.shopModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10, right: 5, left: 5),
      decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColor.background,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withOpacity(0.4), 
                    offset: const Offset(0, 2), 
                    blurRadius: 5,
                    spreadRadius: 2, 
                  )
                ]
      ),
    
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Container(
             padding: const EdgeInsets.all(10),
              width: double.infinity,
             decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: AppColor.white,
                // boxShadow: [
                //   BoxShadow(
                //     color: AppColor.black.withOpacity(0.2), 
                //     offset: const Offset(0, 4), 
                //     blurRadius: 0.2,
                //     spreadRadius: 0, 
                //   )
                // ]
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20)
                  ),
                  child: shopModel.images != null && shopModel.images!.isNotEmpty
                  ? Image.network(
                    "${AppLink.images}/${shopModel.images?[0]["path"]}",
                    fit: BoxFit.cover,
                    height: 200,
                  ) : Text("hp18".tr),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Text("${translateDatabase(shopModel.name, shopModel.nameAr)}",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: Text("${translateDatabase(shopModel.description, shopModel.descriptionAr)}",
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColor.lightGray,
                              fontSize: 15
                            ),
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
      ),
    );
  }

}