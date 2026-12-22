class ApiConstants {
  ApiConstants._();

  // DummyJSON (Auth, User Profile, Cart Sync)
  static const String dummyJsonBaseUrl = 'https://dummyjson.com';
  static const String loginEndpoint = '/auth/login';
  static const String meEndpoint = '/auth/me';
  static const String addUserEndpoint = '/users/add';
  static String updateUserEndpoint(int id) => '/users/$id';
  static String userCartsEndpoint(int userId) => '/carts/user/$userId';
  static const String addCartEndpoint = '/carts/add';
  static String cartByIdEndpoint(int cartId) => '/carts/$cartId';

  // TheMealDB (Categories, Products, Search, Details)
  static const String mealDbBaseUrl = 'https://www.themealdb.com/api/json/v1/1';
  static const String categoriesEndpoint = '/categories.php';
  static const String filterEndpoint = '/filter.php';
  static const String searchEndpoint = '/search.php';
  static const String lookupEndpoint = '/lookup.php';
}
