import 'package:flutter/material.dart';
import 'package:frontend/controller/cartpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:get/get.dart';

class CustomeQuantityVerticalContainer extends StatelessWidget{
  final int index;
  const CustomeQuantityVerticalContainer({super.key, required this.index});
  
  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return GetBuilder<CartpageControllerImp>(
          builder: (controller) => Container(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomQuantityIcon(
                  icon: Icons.add, 
                  onPressed: (){
                    controller.addQuantity(index);
                  }),
                  Center(
                    child: TextFormField(
                      cursorHeight: 30,
                      textAlignVertical: TextAlignVertical.center,
                      cursorColor: AppColor.primaryColor,
                      controller: controller.textEditingControllerList[index],
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: const InputDecoration(
                          border: InputBorder.none, 
                        ),
                      onFieldSubmitted: (value) {
                        int? newValue = int.tryParse(value);
                        if (newValue != null) {
                          controller.setQuantity(newValue, index);
                        }
                      }
                    ),
                  ),
                CustomQuantityIcon(
                  icon: Icons.remove, 
                  onPressed: () {
                    controller.removeQuantity(index);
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