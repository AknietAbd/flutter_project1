import 'package:flutter/material.dart';

import 'coffee_shop.dart';

const _accentColor = Color.fromARGB(255, 248, 103, 217);

const _ingredients = [
  (name: 'Эспрессо', amount: '30 мл'),
  (name: 'Молоко', amount: '180 мл'),
  (name: 'Корица', amount: '15 гр'),
];

void main() {
  const menu = {'Latte': 900, 'Cappuccino': 1000, 'Flat white': 1200};

  menu.forEach((name, price) => print('$name: $price KZT'));

  final order = Order(promoCode: 'COFFEE10');
  order.addDrink(Coffee('Latte', menu['Latte']!, size: 'M', addIn: 'cinnamon'));
  order.printReceipt(cafeName: 'Coffee Break', barista: 'Jane');

  const Payment payment = CardPayment();
  payment.pay(order.total);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Ингредиенты латте'),
          centerTitle: true,
          backgroundColor: _accentColor,
          foregroundColor: Colors.white,
        ),
        body: SafeArea(
          child: ListView.separated(
            itemCount: _ingredients.length,
            itemBuilder: (context, index) {
              final ingredient = _ingredients[index];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: _accentColor,
                  foregroundColor: Colors.white,
                  child: Text(ingredient.name[0]),
                ),
                title: Text(
                  ingredient.name,
                  style: const TextStyle(fontSize: 24),
                ),
                subtitle: Text(
                  ingredient.amount,
                  style: const TextStyle(fontSize: 16),
                ),
              );
            },
            separatorBuilder: (context, index) => const Divider(),
          ),
        ),
      ),
    );
  }
}
