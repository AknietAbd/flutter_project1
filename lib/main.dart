import 'package:flutter/material.dart';

import 'coffee_shop.dart';

void main() {
  const menu = {'Latte': 900, 'Cappuccino': 1000, 'Flat white': 1200};

  menu.forEach((name, price) => print('$name: $price KZT'));

  final order = Order(promoCode: 'COFFEE10');
  order.addDrink(Coffee('Latte', menu['Latte']!, size: 'M', addIn: 'cinnamon'));
  order.printReceipt(cafeName: 'Coffee Break', barista: 'Jane');

  const Payment payment = CardPayment();
  payment.pay(order.total);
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
