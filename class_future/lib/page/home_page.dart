import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // 화면 구성 -- button() --> API 응답 받아서 화면에 정보를 뿌려주세요.
  String? jsonData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: ListView(children: [
          _buildHttpGetJsonData("단일요청"),
          SizedBox(height: 30),
          _buildHttpGetJsonData("전체요청"),
          Text(jsonData ?? ""),
        ]));
  }

  Widget _buildHttpGetJsonData(String requestType) {
    return InkWell(
      onTap: () async {
        if (requestType == "단일요청") {
          print("${requestType} 버튼이 눌러졌어요.");
          await fetchTodo();
        } else {
          print("${requestType} 버튼이 눌러졌어요.");
          await fetchTodoList();
        }
      },
      child: Column(
        children: [
          Container(
            alignment: Alignment.center,
            width: 200,
            height: 50,
            decoration: BoxDecoration(
                color: Colors.amber, borderRadius: BorderRadius.circular(20)),
            child: Text(
              requestType,
              style: TextStyle(color: Colors.black),
            ),
          )
        ],
      ),
    );
  }

  fetchTodo() async {
    const String url = "http://jsonplaceholder.typicode.com/todos/10";
    http.Response response = await http.get(Uri.parse(url));
    setState(() {
      jsonData = response.body;
    });
  }

  fetchTodoList() async {
    const String url = "http://jsonplaceholder.typicode.com/todos";
    http.Response response = await http.get(Uri.parse(url));

    setState(() {
      jsonData = response.body;
    });
  }
}
