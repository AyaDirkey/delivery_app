import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/shop_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ShopImages extends GetView<ShopDetailsControllerImp> {
  const ShopImages({super.key,});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 15),
          height: 200,
          width: double.infinity,
          child: PageView.builder(
            controller: controller.pageImageController,
            onPageChanged: (val) {
              controller.onImageChanged(val);
            },
            itemCount:  controller.shopDetails["images"].length,
            itemBuilder: (BuildContext context, int index) {
              return Image.network(
                "${AppLink.images}/${controller.shopDetails["images"][index]["path"]}",
                fit: BoxFit.cover,
              );
            },
          ),
        ),
        Visibility(
          visible: controller.shopDetails["images"].length > 1,
          child: Container(
            margin: const EdgeInsets.only(bottom: 15),
            alignment: Alignment.center,
            child: SmoothPageIndicator(
                controller: controller.pageImageController,
                count: controller.shopDetails["images"].length,
                effect: const ScrollingDotsEffect(
                    dotWidth: 10,
                    dotHeight: 10,
                    activeDotColor: AppColor.primaryColor,
                    offset: 100)),
          ),
        ),
      ],
    );
  }
}
