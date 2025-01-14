import 'package:delivery_admin_web/core/class/status_request.dart';

handlingData (response){
  if(response is StatusRequest) {
    return response;
  }
  else {
    return StatusRequest.success;
  }
}