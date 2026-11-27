import 'package:flutter/material.dart';


void main() {
  String cafeName = "Coffee Break";
  String name = "Jane";
  int cupCount = 1;

  Map<String, int> menu = {
    'Latte': 900,
    'Cappuccino': 1000,
    'Flat white': 1200,
  };

  menu.forEach((coffee, price) {
    print('$coffee: $price KZT');
  });

  String coffee = 'Latte';
  int price = 0;

  if (menu.containsKey(coffee)) {
    price = menu[coffee]!;
  } else {
    print('Not in menu');
    return;
  }

  List<String> topings = [
    'caramel syrup', 'cinnamon',
    'hazel syrup', 'alternative milk',
  ];

  topings.add('chocolate');
  topings.remove('alternative milk');

  var syrups = topings.where((item) {
    return item.contains('syrup');
  }).toList();

  print('Syrups: ${syrups.join(', ')}');

  for (int i = 0; i < topings.length; i++) {
    print('Add-in: ${topings[i]}');
  }

  bool haveCard = true;
  String size = 'M';
  String payment = 'card';

  int count = 0;
  while (count < cupCount) {
    count++;
  }

  var addPrice = (int number) {
    return number * 150;
  };

  int extra = sizeExtra(size);
  int topingsPrice = addPrice(1);
  int total = (price + extra + topingsPrice) * count;
  int discount = getDiscount(total, haveCard);
  int finalTotal = total - discount;

  printReceipt(cafeName, name, coffee, cupCount,
      price, topings, size, haveCard,
      payment, total, discount, finalTotal);
}

int sizeExtra(String size) {
  switch (size) {
    case 'S':
      return 0;
    case 'M':
      return 200;
    case 'L':
      return 400;
    default:
      return 0;
  }
}

int getDiscount(int total, bool haveCard) {
  if (haveCard == true) {
    return total * 10 ~/ 100;
  } else if (total >= 5000) {
    return total * 5 ~/ 100;
  } else {
    return 0;
  }
}

void printPayment(String payment) {
  switch (payment) {
    case 'card':
      print('Payment: Card');
      break;
    case 'cash':
      print('Payment: Cash');
      break;
    case 'QR':
      print('Payment: QR');
      break;
    default:
      print('Unknown payment');
  }
}

void printReceipt(
    String cafeName, String name, String coffee,
    int cupCount, int price, List<String> topings,
    String size, bool haveCard, String payment,
    int total, int discount, int finalTotal) {

  print('''
  ====CHECK: $cafeName===
  Barista: $name
  Coffee: $coffee
  Number of cups: $cupCount
  Price per cup: $price KZT
  Size: $size
  Add-ins: ${topings[1]}
  Number of add-ins: ${[topings[1]].length}
  Loyalty card: $haveCard
  Total: $total KZT
  Discount: $discount KZT
  Final total: $finalTotal KZT
  ===========================''');

  if (topings[1] == 'caramel syrup') {
    print('Sweet coffee');
  } else {
    print('Regular coffee');
  }

  printPayment(payment);
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(body: Center(child: Text('Hello World!'))),
    );
  }
}
