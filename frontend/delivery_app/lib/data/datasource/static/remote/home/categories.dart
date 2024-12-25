import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);

  getCategories() async{
    var response = await crud.postData(AppLink.categories, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

   showCategory(int id, String token) async{
    var response = await crud.postData(AppLink.showCategory, {
      "id" : "$id"
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}