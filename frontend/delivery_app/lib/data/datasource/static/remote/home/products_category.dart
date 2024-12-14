import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ProductsCategory {
  Crud crud;
  ProductsCategory(this.crud);
  getData() async{
    var response = await crud.getData(AppLink.shops);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}