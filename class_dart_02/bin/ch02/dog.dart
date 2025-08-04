class Dog {
  String name = 'Toto';
  int age = 10;
  String color = 'white';
  int thirsty = 100;

  // 행위
  void drinkWater(Water w) {
    w.drink();
    thirsty = thirsty - 50;
  }
}

class Water {
  double liter = 2.0;
  void drink() {
    liter = liter - 0.5;
  }
}

// 코드의 진입점
void main() {
  Dog dog1 = Dog();
  Dog dog2 = Dog();

  // Person p1 = Person('멍멍', 100);
  Person p2 = Person(money: 500, name: '홍길동');
}

class Person {
  String? name;
  int? money;
  // dart 에서는 생성자 오버로딩을 지원하지 않습니다.
  // Person(this.name,this.money);
  // 선택적 매개변수를 활용해서 생성자 오버로딩을 선언할 필요가 없다.
  Person({this.name, this.money});
}
