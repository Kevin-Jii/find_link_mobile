abstract class ApiConstants {
  // 模拟器访问本地服务器使用 10.0.2.2
  // 真机调试时改成电脑的局域网 IP
  static const String baseUrl = 'http://10.0.2.2:8080/api/app/customer';
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  static const String auth = '';
  static const String login = '/v1/user/login';
  static const String register = '/v1/user/register';
  static const String logout = '/v1/user/logout';

  static const String location = '/location';
  static const String locationUpdate = '$location/update';
  static const String locationHistory = '$location/history';
  static const String locationShare = '$location/share';
}
