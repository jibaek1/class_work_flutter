import 'package:http/http.dart' as http;
import 'package:class_http/models/post.dart';
import 'dart:convert';

void main() async {
  Post post;
  http.Response res = await fetchPost();
  if (res.statusCode == 200) {
    List<dynamic> jsonList = json.decode(res.body);
    print(jsonList[0]['userId']);
    print(jsonList[0]['id']);
    print(jsonList[0]['title']);
    print(jsonList[0]['body']);
  }
}

Future<http.Response> fetchPost() async {
  String url = 'http://jsonplaceholder.typicode.com/posts';
  http.Response response = await http.get(Uri.parse(url));
  print(response);
  return response;
}
