class AppLink {
  static const String host = "http://192.168.1.13:8000";
  static const String server = "$host/api";

  static const String images = "$host/storage";

  static const String phoneLogin = "$server/number_login";
  static const String emailLogin = "$server/email_login";

  static const String logout = "$server/logout";

  static const String signup = "$server/register";
  static const String verifyCode = "$server/verify";

  static const String categories = "$server/categories";
  static const String showCategory = "$categories/show";

  static const String shops = "$server/shops";
  static const String showshop = "$shops/show";

  static const String products = "$server/products";

  //user
  static const String user = "$server/user";
  static const String favorites = "$user/favourites";
  static const String addFavorite = "$favorites/add";
  static const String removeFavorite = "$favorites/remove";
  static const String search = "$user/search";
  static const String update = "$user/update";


  //order
  static const String orders = "$server/orders";
  static const String storeOrder = "$orders/store";
  static const String getOrders = "$orders/index";
  static const String showOrder = "$orders/show";
  static const String cancelOrder = "$orders/cancel";
  static const String driverIndex = "$orders/driverIndex";
  static const String showAcceptedOrders = "$orders/showAcceptedOrders";
  static const String pickOrder = "$orders/pick";
  static const String updateOrderStatus= "$orders/update_order_status";
  static const String orderHistory= "$orders/history";

}
