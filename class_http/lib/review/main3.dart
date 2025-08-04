import 'package:class_http/models/post.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  Post post;
  http.Response res = await fetchPost();
  if (res.statusCode == 200) {
    print('통신 성공');
    print(res.headers.runtimeType);
    print(res.body.runtimeType);
    Map<String, dynamic> jsonMap = json.decode(res.body);
    print(jsonMap.runtimeType);
    print(jsonMap['userId']);
    print(jsonMap['title']);
    post = Post.fromJson(jsonMap);
    print(post.toString());
  }
}

Future<http.Response> fetchPost() async {
  String url = 'http://jsonplaceholder.typicode.com/posts/1';
  http.Response response = await http.get(Uri.parse(url));
  print(response.runtimeType);
  return response;
}
