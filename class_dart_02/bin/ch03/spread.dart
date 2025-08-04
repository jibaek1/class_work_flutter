void main() {
  var user = {
    {"id": 1, "username": "cos", "password": 1234},
    {"id": 2, "username": "ssar", "password": 5678},
  };

  // id : 2 번의 username을 love로 변경
  var newUser = user
      .map((user) => user["id"] = 2 ? {...user, "username": "love"} : user)
      .toList();

  print(user);
  print(newUser);
  // 컬렉션에 데이터 수정 - 잘못된 코드
  // var users = [
  //   {"id":1,"username":"cos","password":1234},
  //   {"id":2,"username":"ssar","password":5678},
  // ];
  //
  // // id : 2 번의 username을 love로 변경
  // var newUsers = users.map(
  //     (users)=> users["id"] = 2 ? {"id":2,"username": "love","password": 5678} : users
  // ).toList();
  //
  // print(users);
  // print(newUsers);

  // 컬렉션 데이터 추가
  // var list = [1, 2, 3];
  // var newList = [...list, 4];
  //
  // print(list);
  // print(newList);

  // Map을 가지고 있는 컬렉션 깊은 복사 - 올바른 코드
  // var list = [
  //   {"id": 1},
  //   {"id": 2}
  // ];
  // var newList = list.map((i) => {...i}).toList();
  //
  // newList[0]["id"] = 500;
  //
  // print(list);
  // print(newList);
  //
  // print(list.hashCode);
  // print(newList.hashCode);

  // Map을 가지고 있는 컬렉션 깊은 복사 - 잘못된 코드
  // var list = [
  //   {"id": 1},
  //   {"id": 2}
  // ];
  // var newList = [...list];
  //
  // newList[0]["id"] = 500;
  // print(list);
  // print(newList);
  //
  // print(list.hashCode);
  // print(newList.hashCode);

  // 깊은 복사
  // var list = [1, 2, 3];
  // var newList = [...list];
  //
  // newList[0] = 500;
  // print(list);
  // print(newList);
}
