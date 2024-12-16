import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class ProductsData {
  Crud crud;
  ProductsData(this.crud);
  getData() async{
    var response = await crud.getData(AppLink.products);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}