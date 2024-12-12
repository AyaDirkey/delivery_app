import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);
  getData() async{
    var response = await crud.getData(AppLink.categories);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}