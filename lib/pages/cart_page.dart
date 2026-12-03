import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:restraunt_app/components/button.dart';
import 'package:restraunt_app/models/food.dart';
import 'package:restraunt_app/models/shop.dart';
import 'package:restraunt_app/themes/color.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void removeFromCart(Food food, BuildContext context){
    final shop = context.read<Shop>();
    shop.removeFromCart(food);
  }
  @override
  Widget build(BuildContext context) {
    return Consumer<Shop>(builder: (context, value, child) => 
    Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: primaryColor,
        title: Text('My Cart',),
      ),
      body: Column(
        children: [
          Expanded(
            child : value.cart.isEmpty == true
             ?
             Center(child: Text('Cart is empty', style: TextStyle(fontSize: 20, color: Colors.white)),)
             : 
             ListView.builder(
              itemCount: value.cart.length,
              itemBuilder: (context, index) {
                final Food food = value.cart[index];
                final String foodName = food.name;
                final String foodPrice = food.price;
                
                
                return Container(
                  decoration: BoxDecoration(color: const Color.fromARGB(255, 156, 90, 85), borderRadius: BorderRadius.circular(15),),
                  margin: const EdgeInsets.only(left: 20, top: 20, right: 20),
                  child: ListTile(
                    title: Text(foodName, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                    subtitle: Text(foodPrice, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => removeFromCart(food, context),
                    )
                  ),
            
                );
                
              },),
          ),
            Padding(
              padding: const EdgeInsets.all(25.0),
              child: MyButton(text: 'Pay Now', onTap: (){}),
            )
        ],
        
      ),
      
    ),);
  }
}