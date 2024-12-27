import 'package:flutter/material.dart';
import 'package:frontend/controller/homepage/homepage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/home/homepage/products/products_list.dart';
import 'package:frontend/view/widget/home/homepage/shops/shop_tile.dart';
import 'package:get/get.dart';

class SearchHomepage extends StatelessWidget {
  const SearchHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomePageControllerImp>(
      builder: (controller) {
        return Column(
          children: [
            Row(
              children: [
                Visibility(
                  visible: controller.shopsSearch.isNotEmpty,
                  child: CustomSearchTap(
                    name: "Shops",
                    onPressed: () {
                      controller.changeSearchType(1);
                    },
                    isActive: controller.searchType == 1,
                  ),
                ),
                Visibility(
                  visible: controller.productsSearch.isNotEmpty,
                  child: CustomSearchTap(
                    name: "products",
                    onPressed: () {
                      controller.changeSearchType(2);
                    },
                    isActive: controller.searchType == 2,
                  ),
                )
              ],
            ),
            Visibility(
              visible: controller.searchType == 0,
              child: Container(
                alignment: Alignment.center,
                margin: const EdgeInsets.symmetric(vertical: 50),
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Icon(
                      color: AppColor.primaryColor,
                      Icons.error_outline,
                      size: 50,),
                    Text(
                      "No shops or products match your search!",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Try searching with different keywords or check for any spelling errors.",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    
                  ],
                ),
          
              ),
            ),
            Visibility(
              visible: controller.searchType == 1,
              child: Column(
                children: [
                  ...List.generate(controller.shopsSearch.length, (index) {
                    return ShopTile(
                      shopModel: controller.shopsSearch[index],
                      onTap: (){
                        controller.goToShopDetailsPage(index);
                      }, 
                    );
                  }
                ),
                ],
              )
            ),
            Visibility(
              visible: controller.searchType == 2,
              child: ProductsList(productsList: controller.productsSearch)
            ),
            
          ],
        );
      }
    );
  }
}

class CustomSearchTap extends StatelessWidget {
  final String name;
  final void Function()? onPressed;
  final bool isActive;
  const CustomSearchTap(
      {super.key, required this.name, this.onPressed, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? AppColor.primaryColor : AppColor.lightGray2,
        boxShadow: [
          BoxShadow(
            color: AppColor.black.withOpacity(0.4),
            offset: const Offset(0, 3),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
      child: MaterialButton(
        onPressed: onPressed,
        child: Text(
          name,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: isActive ? AppColor.white : null
          ),
        ),
      ),
    );
  }
}
