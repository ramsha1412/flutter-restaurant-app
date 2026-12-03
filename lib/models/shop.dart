import 'package:restraunt_app/models/food.dart';
import 'package:flutter/foundation.dart';

class Shop extends ChangeNotifier{
  final List<Food> _foodMenu = [
    
    Food(name: "Fries", price: "5.00", imagePath: 'lib/images/french-fries.png', rating: '4.0'),
    Food(name: "Fried Chicken", price: '10.00', imagePath: 'lib/images/fried-chicken.png', rating: '4.2')
  
  ];

  List<Food> _cart = [];

  List<Food> get foodMenu => _foodMenu;
  List<Food> get cart => _cart;

  void addToCart(Food foodItem, int quantity) {
    for(int i = 0; i < quantity; i++) {
      _cart.add(foodItem);
    }
    notifyListeners();
  }
  void removeFromCart(Food foodItem,) {
      _cart.remove(foodItem);
      
    
    notifyListeners();
  }
}