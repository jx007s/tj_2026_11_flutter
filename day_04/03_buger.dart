void order(String buger, {String side = "없음", String drink = "콜라"}) {
  Map<String, int> price = {
    "치즈": 3500,
    "불고기": 4000,
    "물고기": 3700,
    "감자": 900,
    "치즈스틱": 1200,
    "없음": 0,
    "콜라": 700,
    "사이다": 700,
    "밀크쉐이크": 900,
    "커피": 600,
  };

  final tot = price[buger]! + price[side]! + price[drink]!;

  print(
    "$buger(${price[buger]}), $side(${price[side]}), $drink(${price[drink]}) : $tot",
  );
}

void main() {
  order("불고기");
  order("불고기", side: "치즈스틱");
  order("불고기", side: "감자", drink: "없음");
  order("불고기", side: "치즈스틱", drink: "밀크쉐이크");
  order("불고기", drink: "없음");
}
