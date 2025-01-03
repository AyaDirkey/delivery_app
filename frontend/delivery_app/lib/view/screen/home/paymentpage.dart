import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:frontend/controller/paymentpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    PaymentPageControllerImp controller = Get.put(PaymentPageControllerImp());
    return Scaffold(
        backgroundColor: AppColor.background,
        appBar: AppBar(
            backgroundColor: AppColor.background,
            foregroundColor: AppColor.primaryColor,
            centerTitle: true,
            title: Text("credit".tr),
            titleTextStyle: Theme.of(context).textTheme.titleLarge),
        body: Container(
          padding: const EdgeInsets.all(15),
          child: ListView(children: [
            Obx(() {
              return CreditCardWidget(
                cardNumber: controller.cardNumber.value,
                expiryDate: controller.expiryDate.value,
                cardHolderName: controller.cardHolderName.value,
                cvvCode: controller.cvvCode.value,
                showBackView: controller
                    .isCvvFocused, //true when you want to show cvv(back) view
                onCreditCardWidgetChange: (CreditCardBrand brand) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    controller.changeBrandName(brand.brandName);
                    print("***************${brand.brandName}");
                  });
                }, // Callback for anytime credit card brand is changed
                cardBgColor: AppColor.primaryColor,
                padding: 0,
                isHolderNameVisible: true,
              );
            }),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.all(2),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: AppColor.background, boxShadow: [
                BoxShadow(
                  color: AppColor.black.withOpacity(0.4),
                  offset: const Offset(0, 3),
                  blurRadius: 3,
                  spreadRadius: 1,
                )
              ]),
              child: Form(
                key: controller.formsate,
                child: Column(
                  children: [
                    //Card Number
                    Obx(() => CustomCreditCardTextField(
                        myController: controller.cardNumberController,
                        labelText: "check8".tr,
                        keyboardType: TextInputType.number,
                        hintText: '1234 5678 9012 3456',
                        onChanged: (value) {
                          String formattedValue =
                              controller.formatCardNumber(value);
                          controller.cardNumber.value = formattedValue;
                          controller.cardNumberController.value =
                              TextEditingValue(
                            text: formattedValue,
                          );
                        },
                        isObscure: false,
                        icon: Container(
                          padding: const EdgeInsets.all(5),
                          width: 10,
                          height: 10,
                          child: Image.asset(controller.getCardIcon()),
                        ))),
                    Row(
                      children: [
                        //Expiry date
                        Expanded(
                            child: CustomCreditCardTextField(
                          labelText: "check8".tr,
                          keyboardType: TextInputType.datetime,
                          hintText: 'MM/YY',
                          onChanged: (value) {
                            controller.expiryDate.value = value;
                          },
                          isObscure: false,
                          icon: const Icon(Icons.date_range,
                              color: AppColor.primaryColor),
                        )),
                        const SizedBox(width: 20),

                        //Security code
                        Expanded(
                            child: CustomCreditCardTextField(
                          labelText: "check10".tr,
                          keyboardType: TextInputType.number,
                          hintText: '3 ${"check11".tr}',
                          onChanged: (value) {
                            controller.cvvCode.value = value;
                          },
                          isObscure: true,
                          icon: const Icon(Icons.password,
                              color: AppColor.primaryColor),
                        ))
                      ],
                    ),
                    //Name on card
                    CustomCreditCardTextField(
                      labelText: "check12".tr,
                      keyboardType: TextInputType.text,
                      hintText: 'J.Smith',
                      onChanged: (value) {
                        controller.cardHolderName.value = value;
                      },
                      isObscure: false,
                      icon: const Icon(Icons.account_box,
                          color: AppColor.primaryColor),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
            CustomButton(
              text: 'check13'.tr,
              onPressed: () {
                controller.validateCard();
              },
              isDisabled: false,
            )
          ]),
        ));
  }
}

class CustomCreditCardTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final TextEditingController? myController; 
  final bool isObscure;
  final Widget icon;
  const CustomCreditCardTextField(
      {super.key,
      required this.labelText,
      required this.keyboardType,
      required this.hintText,
      this.onChanged,
      this.myController,
      required this.isObscure,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Container(
            decoration: BoxDecoration(
                color: AppColor
                    .background, // Background color of the TextFormField
                borderRadius: BorderRadius.circular(5),
                boxShadow: [
                  BoxShadow(
                    color: AppColor.black.withOpacity(0.3), // Shadow color
                    spreadRadius: 2,
                    blurRadius: 2,
                    offset: const Offset(0, 2),
                  )
                ]),
            child: TextFormField(
              obscureText: isObscure,
              controller: myController,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.transparent,
                suffixIcon: icon,
                labelStyle: Theme.of(context).textTheme.bodyMedium,
                hintText: hintText,
                hintStyle: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColor.lightGray2),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                  borderSide: BorderSide.none,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                focusedBorder: const OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.primaryColor),
                ),
              ),
              cursorColor: AppColor.primaryColor,
              keyboardType: keyboardType,
              onChanged: onChanged,
            ),
          )
        ],
      ),
    );
  }
}
