import 'package:class_future/main.dart';
import 'package:flutter/material.dart';

void main() {
  print('task 1 .....');

  // 콜백 개념으로 동작 한다.
  var data1 = fetchData().then(
    (value) {
      print("결과값 : ${value}");
      return value;
    },
  );
  print('task 2 .......${data1}');

  print('task 3......');
}

Future<String> fetchData() {
  return Future.delayed(Duration(seconds: 5), () {
    print("fetchData() 메서드 호출");
    return "2초 Data";
  });
}
