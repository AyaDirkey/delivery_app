import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ShopsData {
  Crud crud;
  ShopsData(this.crud);
  postData() async{
    var response = await crud.postData(AppLink.shops, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}