import 'dart:io';

// checkInternet () async {
//   try {
//     var result = await InternetAddress.lookup("google.com");
//     if(result.isNotEmpty && result[0].rawAddress.isNotEmpty){
//       return true;
//     }
//   }
//   on SocketException catch(_){
//     return false;
//   }
// }

Future<bool> checkInternet() async {
  try {
    final result = await InternetAddress.lookup('example.com');
    return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
  } catch (e) {
    return false; // No internet connection
  }
}