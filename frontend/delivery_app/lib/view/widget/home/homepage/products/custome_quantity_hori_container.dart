import 'package:flutter/material.dart';
import 'package:frontend/controller/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomeQuantityHorizontalContainer extends StatelessWidget{
  const CustomeQuantityHorizontalContainer({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return GetBuilder<ProductDetailsControllerImp>(
          builder: (controller) => Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColor.lightGray2,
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
                  Container(
                    width: 30,
                    height: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: TextFormField(
                      controller: controller.quantityTextController,
                      //initialValue: "${controller.quantity}",
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: const InputDecoration(
                          border: InputBorder.none, 
                        ),
                      onFieldSubmitted: (value) {
                        int? newValue = int.tryParse(value);
                        if (newValue != null) {
                          controller.setQuantity(newValue);
                        }
                      }
                    )
                  ),
                // Text("${controller.quantity}",
                //   style: Theme.of(context).textTheme.bodyMedium
                //   ),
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