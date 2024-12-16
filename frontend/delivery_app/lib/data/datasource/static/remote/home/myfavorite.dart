import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class MyfavoriteData {
  Crud crud;
  MyfavoriteData(this.crud);
  getData(String token) async{
    var response = await crud.getData(AppLink.favorite, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}