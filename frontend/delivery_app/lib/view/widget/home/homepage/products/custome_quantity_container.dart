import 'package:flutter/material.dart';
import 'package:frontend/controller/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomeQuantityContainer extends StatelessWidget{
  const CustomeQuantityContainer({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return GetBuilder<ProductDetailsControllerImp>(
          builder: (controller) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColor.darkGray,
          ),
          padding:const EdgeInsets.symmetric(vertical: 5),
          child: Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CustomQuantityIcon(
                  icon: Icons.remove, 
                  onPressed: (){
                    controller.removeQuantity();
                  }),
                Text("${controller.quantity}",
                  style: Theme.of(context).textTheme.bodyMedium
                  ),
                CustomQuantityIcon(
                  icon: Icons.add, 
                  onPressed: () {
                    controller.addQuantity();
                  },)
              ],
            )
          ),
        ));
      }
    );
  }
}

class CustomQuantityIcon extends StatelessWidget {
  final IconData icon;
  final void Function()? onPressed;
  const CustomQuantityIcon({super.key, required this.icon, required this.onPressed});
  
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed, 
      icon: Icon(icon),
      color: AppColor.gray,);
  }

}