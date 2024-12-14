import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ProductsCategoryData {
  Crud crud;
  ProductsCategoryData(this.crud);
  getData() async{
    var response = await crud.getData(AppLink.shops);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}