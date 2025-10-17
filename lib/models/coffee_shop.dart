import 'package:flutter/material.dart';
import 'coffee.dart';

class CoffeeShop extends ChangeNotifier{

  final List<Coffee> _shop = [

    Coffee(
      name: 'Dark Black',
      price: '4.10',
        imagePath: "lib/images/black.png",
    ),

    Coffee(
        name: 'Latte',
        price: '4.20',
        imagePath: "lib/images/latte.png",
    ),

    Coffee(
        name: 'Espresso',
        price: '3.50',
        imagePath: "lib/images/espresso.png",
    ),

    Coffee(
        name: 'Iced coffee',
        price: '5.10',
        imagePath: "lib/images/iced_coffee.png",
    ),

  ];

  List<Coffee> _userCart = [];

  List<Coffee> get coffeeShop => _shop;

  List<Coffee> get userCart => _userCart;

  void addItemToCart(Coffee coffee){
    _userCart.add(coffee);
    notifyListeners();
  }

  void removeItemFromCart(Coffee coffee){
    _userCart.remove(coffee);
    notifyListeners();
  }


}