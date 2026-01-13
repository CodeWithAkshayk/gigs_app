class ApiConstants {
  static const String baseUrl = 'https://dummyjson.com';
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}

class ApiEndpoints {
  static const String getTalents = '/users';
  static const String getGames = '/posts';
}
