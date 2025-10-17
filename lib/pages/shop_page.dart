import 'package:flutter/material.dart';
import 'package:projectcoffee/components/coffee_tile.dart';
import 'package:projectcoffee/models/coffee_shop.dart';
import 'package:provider/provider.dart';
import '../models/coffee.dart';

class ShopPage extends StatefulWidget{
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}
class _ShopPageState extends State<ShopPage>{

  void addToCart(Coffee coffee) {
    Provider.of<CoffeeShop>(context, listen: false).addItemToCart(coffee);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.brown,
        title: const Center(
          child: Text(
            "Successfully added to your Cart",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
      ),
    );

  }

  @override
  Widget build(BuildContext context){
    return Consumer<CoffeeShop>(builder: (context, value, child) => SafeArea(
      child: Padding(
          padding: const EdgeInsets.all(25.0),
      child: Column(
      children: [
        const Text(
          "How would you like your coffee?",
        style: TextStyle(fontSize: 30),
      ),

        const SizedBox(height: 40),

        Expanded(
          child: ListView.builder(
            itemCount: value.coffeeShop.length,
              itemBuilder: (context, index){

            Coffee eachCoffee = value.coffeeShop[index];

            return CoffeeTile(
                coffee: eachCoffee,
              icon: Icon(Icons.add),
              onPressed: () => addToCart(eachCoffee),

            );


        }),
        ),
      ],
    ),
    ),
    ),
    );
  }
}