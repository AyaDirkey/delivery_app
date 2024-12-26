import 'package:flutter/material.dart';
import 'package:frontend/controller/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/linkapi.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:frontend/view/widget/home/homepage/products/custom_discount_container.dart';
import 'package:frontend/view/widget/home/homepage/products/custome_quantity_hori_container.dart';
import 'package:frontend/view/widget/home/homepage/products/cutome_product_price.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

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
                  Visibility(
                    visible: controller.productDetails!.images!.length > 1,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 15),
                      alignment: Alignment.center,
                      child: SmoothPageIndicator(
                          controller: controller.pageImageController,
                          count: controller.productDetails!.images!.length,
                          effect: const ScrollingDotsEffect(
                              dotWidth: 10,
                              dotHeight: 10,
                              activeDotColor: AppColor.primaryColor,
                              offset: 100)),
                    ),
                  ),
                  // Products Name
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
                  //Product Price
                  CutomeProductPrice(
                    fontSize: 20,
                    price: controller.productDetails!.price!,
                    discount: controller.productDetails!.discount!,
                  ),
                  //Product Describtion
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      "${controller.productDetails!.description}",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      children: [
                        Text(
                          "${controller.productDetails!.shopModel!.name}",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        InkWell(
                          onTap: (){
                            controller.goToShop();
                          },
                          child: Text(
                            " Visit Store ",
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColor.primaryColor,
                              fontWeight: FontWeight.bold
                            )
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: Row(
                      children: [
                      //Quantity
                        Expanded(
                          flex: 3,
                          child: Container(
                            height: 50,
                            margin: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 5),
                            child: const CustomeQuantityHorizontalContainer(),
                          ),
                        ),
                        // Add To Cart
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
        controller.productDetails!.images != null &&
                controller.productDetails!.images!.isNotEmpty
            ? SizedBox(
                child: PageView.builder(
                controller: controller.pageImageController,
                onPageChanged: (val) {
                  controller.onImageChanged(val);
                },
                itemCount: controller.productDetails!.images!.length,
                itemBuilder: (BuildContext context, int index) {
                  return Image.network(
                    "${AppLink.images}/${controller.productDetails!.images![index]["path"]}",
                    fit: BoxFit.contain,
                  );
                },
              )
                // Image.network(
                //     "${AppLink.images}/${controller.productDetails!.images?[0]["path"]}"
                )
            : const Center(child: Text("image not found")),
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
