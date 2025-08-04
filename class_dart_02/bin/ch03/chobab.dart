void main() {
  // var chobab = ["새우초밥", "광어초밥", "연어초밥"];
  // var chobabchange = chobab.map((i) => "간장_" + i);
  // print(chobabchange);

  var chobab = ["새우초밥", "광어초밥", "연어초밥"];
  var chobabchange = chobab.where((i) => i != "광어초밥");
  print(chobabchange);
}
