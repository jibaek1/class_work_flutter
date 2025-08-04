import 'dart:convert';
import 'package:class_http/models/todo.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() async {
  Todo todo;
  http.Response res = await fetchTodo();
  if (res.statusCode == 200) {
    print('통신 성공');
    print(res.headers.runtimeType);
    print('---------------------------------');
    print(res.body.runtimeType);
    print('---------------------------------');
    // String 문자열을 Map<String, dynamic> 타입으로 변환 처리
    Map<String, dynamic> jsonMap = json.decode(res.body);
    print(jsonMap.runtimeType);
    print('---------------------------------');
    print(jsonMap['userId']);
    print(jsonMap['title']);
    todo = Todo.fromJson(jsonMap);
    print(todo.toString());
  }
}

Future<http.Response> fetchTodo() async {
  String url = "http://jsonplaceholder.typicode.com/todos/1";
  http.Response response = await http.get(Uri.parse(url));
  print(response.runtimeType);
  return response;
}
