void main() {
  // Dart 함수
  // 문제1 - 원에 면접 구하는 함수를 설계하세요
  // 반지름 값은 5.0
  calculateCircleArea(5);
  // 문제2 - 직사각형의 면접을 구하는 함수를 설계하세요
  // 가로 길이 3.0, 세로 길이 4.0
  print(calculateRectangleArea(2, 3));
}

// 문제 1번 함수를 완성 하시오.
double calculateCircleArea(double r) {
  return 3.14 * r * r;
}

// 문제 2번 함수를 완성 하시오.
double calculateRectangleArea(double width, double height) {
  return width * height;
}
