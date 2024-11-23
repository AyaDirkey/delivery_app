import 'package:flutter/material.dart';
import 'package:frontend/core/constant/color.dart';
import 'package:frontend/data/datasource/static/static.dart';
import 'package:frontend/controller/onboarding_controller.dart';
import 'package:frontend/view/widget/onboarding/custombutton.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoarding extends GetView<OnBoardingControllerImp> {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OnBoardingControllerImp()) ; 
    return  
      Scaffold(
        body: Column(
          children: [
            Expanded(
              flex: 5,
              child: PageView.builder(
                controller: controller.pageController,
                onPageChanged: (val){
                  controller.onPageChanged(val) ; 
                },
                itemCount: onBoardingList.length,
                itemBuilder: (context, i) => Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(onBoardingList[i].image!),
                      fit: BoxFit.cover
                    ),
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: const LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: <Color>[
                        Colors.transparent,
                        Color(0xB5000000),
                        Colors.black,
                       
                    ])
                    ),
                     child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(onBoardingList[i].title!,
                          style: const TextStyle(
                            color: AppColor.white,
                              fontWeight: FontWeight.bold, fontSize: 27)),
                      Container(
                          width: double.infinity,
                          alignment: Alignment.center,
                          child: Text(
                            onBoardingList[i].body!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                                color: AppColor.gray,
                                fontSize: 18),
                          )),
                    ],
                  ),)
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                color: Colors.black,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  const SizedBox(height: 30),
                          SmoothPageIndicator(
                            controller: controller.pageController, 
                            count: onBoardingList.length,
                            effect: const ExpandingDotsEffect(
                              dotWidth: 10,
                              dotHeight: 10,
                              activeDotColor: AppColor.primaryColor,
                              offset: 100
                            )
                          ),
                          const SizedBox(height: 10),
                          CustomButtonOnBoarding(),
                ],
                              ),
              )
        )],
        ),
        


        /*Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImageAsset.onboarding1),
              fit: BoxFit.cover
            )
          ),
          child: const SafeArea(
            child: Column(children: [
              Expanded(
                flex: 3,
                child: CustomSliderOnBoarding(),
              ),
              Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      CustomDotControllerOnBoarding(),
                      Spacer(flex: 2),
                      CustomButtonOnBoarding()
                    ],
                  ))
            ]),
          ),
        )*/);
  }
}