// Dart 에서 기본적로 제공하는 라이브러리 import 합니다.
import 'dart:math';

void main() {
  Set<int> lotto = {};

  // Random 클래스는 dart:math 라이브러리를 사용합니다
  Random r = Random();
  lotto.add(r.nextInt(45) + 1);
  lotto.add(r.nextInt(45) + 1);
  lotto.add(r.nextInt(45) + 1);
  lotto.add(r.nextInt(45) + 1);
  lotto.add(r.nextInt(45) + 1);
  lotto.add(r.nextInt(45) + 1);

  print(lotto);

  // toList() 함수를 사용하면 List 타입으로 변경 가능합니다.
  List<int> lottoList = lotto.toList();
  // List 타입은 sort() 메서드로 정렬할 수 있다.
  lottoList.sort();
  print(lottoList);

  var list = [1, 2, 3, 4];

  for (int i = 0; i < list.length; i++) {
    print(list + [i]);
  }
}
