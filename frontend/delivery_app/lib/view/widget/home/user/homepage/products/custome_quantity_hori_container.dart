import 'package:flutter/material.dart';
import 'package:frontend/controller/home/user/product_details_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/shared/box_shadow.dart';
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
            color: AppColor.tileColor,
            boxShadow: [
              appBoxShadow()
            ]
          ),
          padding:const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CustomQuantityIcon(
                icon: Directionality.of(context) == TextDirection.rtl 
                ? Icons.add
                : Icons.remove, 
                onPressed: () {
                  if(Directionality.of(context) == TextDirection.rtl){
                    controller.addQuantity();
                  }
                  else {
                    controller.removeQuantity();
                  }
                },),
                Container(
                  alignment: Alignment.center,
                  margin: const EdgeInsets.only(bottom: 10),
                  width: 30,
                  height: double.infinity,
                  child: TextFormField(
                    cursorHeight: 20,
                    cursorColor: AppColor.primaryColor,
                    controller: controller.quantityTextController,
                    //initialValue: "${controller.quantity}",
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 20
                    ),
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
                icon: Directionality.of(context) == TextDirection.rtl 
                ? Icons.remove
                : Icons.add, 
                onPressed: () {
                  if(Directionality.of(context) == TextDirection.rtl){
                    controller.removeQuantity();
                  }
                  else {
                    controller.addQuantity();
                  }
                },)
            ],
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