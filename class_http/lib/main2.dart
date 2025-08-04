import 'dart:convert';
import 'package:class_http/models/todo.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() async {
  http.Response res = await fetchTodo();
  List<dynamic> jsonList = json.decode(res.body);
  print(jsonList.runtimeType);
  print(jsonList[1]['title']);
  print(jsonList[1]['id']);
}

Future<http.Response> fetchTodo() async {
  String url = "http://jsonplaceholder.typicode.com/todos";
  http.Response response = await http.get(Uri.parse(url));
  print(response.runtimeType);
  return response;
}
