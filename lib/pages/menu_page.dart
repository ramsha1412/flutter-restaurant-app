import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:restraunt_app/components/button.dart';
import 'package:restraunt_app/components/food_tile.dart';
import 'package:restraunt_app/themes/color.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:restraunt_app/models/food.dart';
import 'package:restraunt_app/pages/food_details_page.dart';
import 'package:provider/provider.dart';
import 'package:restraunt_app/models/shop.dart'; 

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  
  
  void navigateToFoodDetails(int index) {

    final shop = context.read<Shop>();
    final foodMenu = shop.foodMenu;

    Navigator.push(context, MaterialPageRoute(builder: (context) => FoodDetailsPage(
      food: foodMenu[index],
    )));
  }
  @override
  Widget build(BuildContext context) {
    final shop = context.read<Shop>();
    final foodMenu = shop.foodMenu;
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        leading: Icon(
          Icons.menu,
          color: Colors.grey[900],

        ),
        title: Text('Menu', style: TextStyle(color: Colors.grey[900],)),
        actions: [
          IconButton(
            onPressed: (){
              Navigator.pushNamed(context, '/cartpage');
            }, 
            icon: Icon(Icons.shopping_cart))
        ],
      ),
      body: SafeArea(
        
        child: SingleChildScrollView(
          child: Column(children: [
            Container(
              decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(15)),
              margin: const EdgeInsets.symmetric(horizontal: 25),
              padding: EdgeInsets.all(25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                  Text("Get 32% Promo",
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 20,
                    color: Colors.white,
                  ),),
                  const SizedBox(height: 20, width: 20,),
                  MyButton(text: 'Redeem', onTap: (){})
                    ],
                  ),
                  Image.asset('lib/images/pizza.png', height: 100,),
                ],
              ),
            ),
            const SizedBox(height: 25,),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                
                decoration: InputDecoration(
                  hintText: 'Search for your favourites',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.grey.shade400)
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide(color: Colors.white)
                  )
                ),
              ),
            ),
            const SizedBox(height: 25,),
            Align(
              alignment: Alignment.centerLeft,
              child: 
                Padding(
                  padding: const EdgeInsets.only(left: 25.0),
                  child: Text('Food Menu',
                  
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),),
                ),
              
            ),
            const SizedBox(height: 10,),
            SizedBox(
              height: 245,
              child: ListView.builder(scrollDirection: Axis.horizontal, itemCount: foodMenu.length, itemBuilder: (context, index) => FoodTile(
                onTap: () => navigateToFoodDetails(index),
                food: foodMenu[index],
              ),),
            ),
            const SizedBox(height: 25,),
            
            Container(
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(15),
              ),
              margin: EdgeInsets.only(left: 20, bottom: 25, right: 20),
              padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Image.asset('lib/images/burger.png', height: 60,),
                
            
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Double Cheese Burger",
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 10,),
                Text(
                  '\$8.00',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
                
          
          Icon(Icons.favorite_outline,
            color: Colors.grey,),
                ],
                ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}