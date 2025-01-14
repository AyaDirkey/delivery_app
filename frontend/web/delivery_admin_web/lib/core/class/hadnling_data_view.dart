// import 'package:delivery_admin_web/core/class/status_request.dart';
// import 'package:delivery_admin_web/core/constant/imageassets.dart';
// import 'package:flutter/material.dart';
// import 'package:frontend/core/class/statusrequest.dart';
// import 'package:frontend/core/constant/imageasset.dart';
// import 'package:get/get.dart';
// import 'package:lottie/lottie.dart';

// class HandlingDataView extends StatelessWidget {
//   final StatusRequest statusRequest;
//   final Widget widget;
//   const HandlingDataView(
//       {super.key, required this.statusRequest, required this.widget});

//   @override
//   Widget build(BuildContext context) {
//     return statusRequest == StatusRequest.loading
//         ? const CustomeHandleDataViewContainer(
//             lottie: AppImageAsset.loading,
//           )
//         : statusRequest == StatusRequest.offlinefaliure
//             ? const CustomeHandleDataViewContainer(
//                 lottie: AppImageAsset.offlinefaliure)
//             : statusRequest == StatusRequest.serverfailure ||
//                     statusRequest == StatusRequest.serverException
//                 ? const CustomeHandleDataViewContainer(
//                     lottie: AppImageAsset.serverfailure,
//                   )
//                 : statusRequest == StatusRequest.failure
//                     ? const CustomeHandleDataViewContainer(
//                         lottie: AppImageAsset.serverfailure,
//                       )
//                     : widget;
//   }
// }

// class CustomeHandleDataViewContainer extends StatelessWidget {
//   final String lottie;
//   const CustomeHandleDataViewContainer({super.key, required this.lottie});

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: Get.height,
//       child: Stack(
//         children: [
//           Center(
//             child: Lottie.asset(lottie),
//           ),
//           ListView()
//         ],
//       ),
//     );
//   }
// }

// class HandlingDataRequest extends StatelessWidget {
//   final StatusRequest statusRequest;
//   final Widget widget;
//   const HandlingDataRequest(
//       {super.key, required this.statusRequest, required this.widget});

//   @override
//   Widget build(BuildContext context) {
//     return statusRequest == StatusRequest.loading
//         ? Center(
//             child: Lottie.asset(AppImageAsset.loading),
//           )
//         : statusRequest == StatusRequest.offlinefaliure
//             ? Center(
//                 child: Lottie.asset(AppImageAsset.offlinefaliure),
//               )
//             : statusRequest == StatusRequest.serverfailure
//                 ? Center(
//                     child: Lottie.asset(AppImageAsset.serverfailure),
//                   )
//                 : widget;
//   }
// }
