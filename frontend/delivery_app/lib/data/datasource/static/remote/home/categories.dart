import 'package:frontend/core/class/crud.dart';
import 'package:frontend/linkapi.dart';

class CategoriesData {
  Crud crud;
  CategoriesData(this.crud);

  getCategories({String? url}) async{
    String link = "";
    if(url != null){
      link += url;
    }
    else{
      link = AppLink.categories;
    }
    var response = await crud.postData(link, {});
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }

   showCategory(int id, String token, {String? url}) async{
    String link = "";
    if(url != null){
      link += url;
    }
    else{
      link = AppLink.showCategory;
    }
    var response = await crud.postData(link, {
      "id" : "$id"
    }, token: token);
    return response.fold((fnL) => fnL, (fnR) => fnR);
  }
}