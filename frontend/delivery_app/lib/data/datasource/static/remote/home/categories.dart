import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);
  postData() async{
    var response = await crud.postData(AppLink.categories, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}