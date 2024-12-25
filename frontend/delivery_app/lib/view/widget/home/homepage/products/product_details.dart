import 'package:flutter/material.dart';
import 'package:frontend/controller/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/homepage/products/custom_discount_container.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_quantity_hori_container.dart';
import 'package:frontend/view/widget/home/homepage/products/cutome_product_price.dart';
import 'package:get/get.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (context) {
      return GetBuilder<ProductDetailsControllerImp>(
          builder: (controller) => Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    height: 220,
                    child: CustomeProductImage(),
                  ),
                  Container(
                      margin: const EdgeInsets.only(top: 10),
                      child: Text(
                        "${controller.productDetails!.name}",
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: AppColor.primaryColor),
                        textAlign: TextAlign.center,
                      )),
                  CutomeProductPrice(
                    fontSize: 20,
                    price: controller.productDetails!.price!,
                    discount: controller.productDetails!.discount!,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      "${controller.productDetails!.description}",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Container(
                            height: 50,
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 5),
                            child: const CustomeQuantityHorizontalContainer(),
                          ),
                        ),
                        Expanded(
                          flex: 5,
                          child: Container(
                            height: 50,
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 5),
                            child: CustomButton(
                              onPressed: () {
                                controller.clickAddButton();
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text(
                                      "${controller.productDetails!.name} has been added to the cart successfully!"),
                                ));
                                Navigator.pop(context);
                              },
                              text: "Add ${controller.totalprice!.toInt()} SYP",
                              isDisabled: controller.quantity == 0,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )));
    });
  }
}

class CustomeProductImage extends GetView<ProductDetailsControllerImp> {
  const CustomeProductImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          child: Container(
            width: double.infinity,
            height: 150,
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColor.lightGray,
                      AppColor.white,
                    ])),
          ),
        ),
        Positioned(
          bottom: 1,
          right: 20,
          left: 20,
          child: controller.productDetails!.images != null && controller.productDetails!.images!.isNotEmpty
          ? Image.network(
              "${AppLink.images}/${controller.productDetails!.images?[1]["path"]}"
            )
            : const Center(child: Text("image not found")),
        ),
        Visibility(
          visible: controller.productDetails!.discount != 0,
          child: Positioned(
              width: 80,
              height: 80,
              child: CustomDiscountContainer(
                  discountText:
                      "%${(controller.productDetails!.discount! * 100).toInt()} \n OFF")),
        ),
      ],
    );
  }
}
