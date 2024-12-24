class AppLink {
  static const String host = "http://192.168.1.13:8000";
  static const String server = "$host/api";
  
  static const String images = "$host/storage";

  static const String phoneLogin = "$server/number_login";
  static const String emailLogin = "$server/email_login";

  static const String signup = "$server/register";
  static const String verifyCode = "$server/verify";


  //Home
  static const String categories = "$server/categories";
  static const String showCategories = "$categories/show";

  static const String shops = "$server/shops";
  static const String products = "$server/products";

  static const String favorite = "$server/user/favourites";
  static const String addFavorite = "$favorite/add";
  static const String removeFavorite = "$favorite/remove";



}