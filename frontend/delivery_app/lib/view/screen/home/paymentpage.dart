import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:frontend/controller/paymentpage_controller.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/core/functions/valid_input.dart';
import 'package:frontend/view/widget/custom_button.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PaymentPageControllerImp());
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
          backgroundColor: AppColor.background,
          foregroundColor: AppColor.primaryColor,
          centerTitle: true,
          title: const Text("Credit Card"),
          titleTextStyle: Theme.of(context).textTheme.titleLarge),
      body: GetBuilder<PaymentPageControllerImp>(builder: (controller) {
        return Container(
          padding: const EdgeInsets.all(15),
          child: ListView(children: [
            CreditCardWidget(
              cardNumber: controller.cardNumber,
              expiryDate: controller.expiryDate,
              cardHolderName: controller.cardHolderName,
              cvvCode: controller.cvvCode,
              showBackView: controller
                  .isCvvFocused, //true when you want to show cvv(back) view
              onCreditCardWidgetChange: (CreditCardBrand
                  brand) {}, // Callback for anytime credit card brand is changed
              cardBgColor: AppColor.primaryColor,
              padding: 0,
              isHolderNameVisible: true,
            ),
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
                    CustomCreditCardTextField(
                      valid: (val) {
                        return validateCardNumber(val!);
                      },
                      labelText: "Card Number",
                      keyboardType: TextInputType.number,
                      hintText: '1234 5678 9012 3456',
                      maxLength: 16,
                      onChanged: (value){
                        controller.setCardNumber(value);
                      },
                    ),
                    Row(
                      children: [
                        //Expiry date
                        Expanded(
                            child: CustomCreditCardTextField(
                          valid: (val) {
                            return validateCardExpiryDate(val!);
                          },
                          labelText: "Expiry date",
                          keyboardType: TextInputType.datetime,
                          hintText: 'MM/YY',
                          maxLength: 5,
                          onChanged: (value){
                            controller.setExpiryDate(value);
                          },
                        )),
                        const SizedBox(width: 20),
                        //Security code
                        Expanded(
                            child: CustomCreditCardTextField(
                          valid: (val) {
                            return validateCVV(val!);
                          },
                          labelText: "Security code",
                          keyboardType: TextInputType.number,
                          hintText: '3 digits',
                          maxLength: 3,
                          onChanged: (value){
                            controller.setCvvCode(value);
                          },
                        ))
                      ],
                    ),
                    //Name on card
                    CustomCreditCardTextField(
                      valid: (val){
                        return validInput(val, 2, 255, "name");
                      },
                      labelText: "Name on card",
                      keyboardType: TextInputType.text,
                      hintText: 'J.Smith',
                      maxLength: null,
                      onChanged: (value){
                        controller.setCardHolderName(value);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
            CustomButton(
              text: 'Validate',
              onPressed: () {
                controller.validateCard();
              },
              isDisabled: false,
            )
          ]),
        );
      }),
    );
  }
}

class CustomCreditCardTextField extends StatelessWidget {
  final String labelText;
  final String hintText;
  final TextInputType? keyboardType;
  final int? maxLength;
  final String? Function(String?)? valid;
  final void Function(String)? onChanged;
  
  const CustomCreditCardTextField(
      {super.key,
      required this.labelText,
      required this.keyboardType,
      required this.hintText,
      required this.maxLength,
      this.valid, this.onChanged});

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
          TextFormField(
            validator: valid,
            decoration: InputDecoration(
              labelStyle: Theme.of(context).textTheme.bodyMedium,
              hintText: hintText,
              hintStyle: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColor.lightGray2),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: const BorderSide(),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: AppColor.primaryColor),
              ),
            ),
            maxLength: maxLength,
            cursorColor: AppColor.primaryColor,
            keyboardType: keyboardType,
            onChanged: onChanged,
          )
        ],
      ),
    );
  }
}
