import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:class_http/models/user.dart';

void main() async {
  User user;
  http.Response res = await fetchUser();
  if (res.statusCode == 200) {
    print('통신 성공');
    print(res.headers.runtimeType);
    print(res.body.runtimeType);
    Map<String, dynamic> jsonMap = json.decode(res.body);
    print(jsonMap.runtimeType);
    print(jsonMap['id']);
    print(jsonMap['name']);
    user = User.fromJson(jsonMap);
    print(user.toString());
  }
}

Future<http.Response> fetchUser() async {
  String url = 'http://jsonplaceholder.typicode.com/users/1';
  http.Response response = await http.get(Uri.parse(url));
  print(response.runtimeType);
  return response;
}
