import 'package:flutter/material.dart';
import 'package:projectcoffee/components/coffee_tile.dart';
import 'package:projectcoffee/models/coffee_shop.dart';
import 'package:provider/provider.dart';
import '../models/coffee.dart';

class CartPage extends StatefulWidget{
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}
class _CartPageState extends State<CartPage>{

  void removeFromCart(Coffee coffee){

    Provider.of<CoffeeShop>(context, listen: false).removeItemFromCart(coffee);

  }

  void payNow(){

  }
  @override
  Widget build(BuildContext context){
    return Consumer<CoffeeShop>(
      builder: (context, value, child) => SafeArea(
      child: Padding(
          padding: const EdgeInsets.all(20.0),
      child: Column(
      children: [
        Text(
          'Your Cart',
          style: TextStyle(fontSize: 25),
        ),
        
        Expanded(
            child: ListView.builder(
              itemCount: value.userCart.length,
                itemBuilder: (context, index){
              Coffee eachCoffee = value.userCart[index];
        return CoffeeTile(
        coffee: eachCoffee,
            onPressed: () => removeFromCart(eachCoffee),
            icon: Icon(Icons.delete)
        );
        }),
      ),

        GestureDetector(
          onTap: payNow,
          child: Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.brown,
              borderRadius: BorderRadius.circular(50),
            ),
            child: const Center(
              child: Text(
                "Pay Now",
                style: TextStyle(fontSize: 20 ,
                    color: Colors.white),
              ),
            ),
          ),
        )
      ],
      ),
      ),
      ),
    );
  }
}