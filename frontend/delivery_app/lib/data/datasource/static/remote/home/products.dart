import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ProductsData {
  Crud crud;
  ProductsData(this.crud);
  postData() async{
    var response = await crud.postData(AppLink.products, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}