void main() {
  // 서버에서 받는 JSON 응답 형태는 크게 2가지 타입으로 나뉩니다.

  // 1. jSON Object Type - 단일 객체
  String jsonStr1 = '''
  {
    "userId" : 1
    "title" : "my title",
    "completed": true
  },
  {
    "userId" : 1
    "title" : "my title",
    "completed": true
  },
  {
    "userId" : 1
    "title" : "my title",
    "completed": true
  }

''';

  // HTTP 응답 구조
  // http.Response
  // --- statusCode (int)
  // --- headers (Map<String, String>)
  // --- body (String) --> JSON 형식의 문자열 데이터
}
