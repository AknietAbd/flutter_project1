abstract class Drink {
  const Drink(this.name, this.price);
  final String name;
  final int price;

  String get description;
}

class Coffee extends Drink {
  const Coffee(super.name, super.price, {this.size = 'S', this.addIn});
  final String size;
  final String? addIn;

  @override
  int get price {
    final sizeExtra = switch (size) {
      'M' => 200,
      'L' => 400,
      _ => 0,
    };
    return super.price + sizeExtra + (addIn == null ? 0 : 150);
  }

  @override
  String get description {
    final topping = addIn;
    return 'Coffee: $name ($size)${topping == null ? '' : ', $topping'}';
  }
}

class Tea extends Drink {
  const Tea(super.name, super.price);

  @override
  String get description => 'Tea: $name';
}

class Order {
  Order({this.promoCode});
  final String? promoCode;
  final List<Drink> _drinks = [];

  void addDrink(Drink drink) {
    _drinks.add(drink);
  }

  int get subtotal => _drinks.fold(0, (sum, drink) => sum + drink.price);
  int get discount => promoCode == 'COFFEE10' ? subtotal ~/ 10 : 0;
  int get total => subtotal - discount;

  void printReceipt({required String cafeName, required String barista}) {
    print('==== CHECK: $cafeName ====');
    print('Barista: $barista');
    for (final drink in _drinks) {
      print('${drink.description} — ${drink.price} KZT');
    }
    print('Total: $subtotal KZT');
    print('Discount: $discount KZT');
    print('Final total: $total KZT');
  }
}

abstract class Payment {
  const Payment();

  void pay(int amount);
}

class CardPayment extends Payment {
  const CardPayment();

  @override
  void pay(int amount) => print('Payment: Card — $amount KZT');
}

class CashPayment extends Payment {
  const CashPayment();

  @override
  void pay(int amount) => print('Payment: Cash — $amount KZT');
}
