import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:restraunt_app/components/button.dart';
import 'package:restraunt_app/models/food.dart';
import 'package:restraunt_app/models/shop.dart';
import 'package:restraunt_app/themes/color.dart';
import 'package:provider/provider.dart';

class FoodDetailsPage extends StatefulWidget {
  final Food food;

  const FoodDetailsPage({super.key,
  required this.food,});

  @override
  State<FoodDetailsPage> createState() => _FoodDetailsPageState();
}

class _FoodDetailsPageState extends State<FoodDetailsPage> {
  int count = 0;
  
  @override
  Widget build(BuildContext context) {
    void addToCart(){
      if(count > 0){
        final shop = context.read<Shop>();
        shop.addToCart(widget.food, count);
        showDialog(
          context: context, 
          barrierDismissible: false,
          builder: (dialogContext) => AlertDialog(
            backgroundColor: primaryColor,
            content: const Text('Successfully added to cart', style: TextStyle(color: Colors.white,), textAlign: TextAlign.center,),
            actions: [
              IconButton(
                onPressed: (){
                  Navigator.pop(dialogContext);
                  Navigator.pop(context);
                }, 
                icon: const Icon(Icons.done, color: Colors.white, size: 20,))
            ],
          ),);
      }
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        
        children: [
          Expanded(child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 25),
            children: [
              Image.asset(widget.food.imagePath, height: 200,),
              SizedBox(height: 25,),
              Row(
                children: [
                  Icon(Icons.star, color: Colors.amber,),
                  Text(widget.food.rating, style: GoogleFonts.dmSerifDisplay(
                    fontSize: 16,
                    color: Colors.grey[900],
                  ),),
                ],
              ),
              SizedBox(height: 5,),
              
              Text(widget.food.name, style: GoogleFonts.dmSerifDisplay(
                fontSize: 25,
                color: Colors.grey[900],
              ),),
              SizedBox(height: 25,),
              Text('Description', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              Text("Hand-cut from farm-fresh potatoes and double-fried for that unmistakable golden crunch on the outside while staying soft and fluffy on the inside. Lightly tossed in flaky sea salt right out of the fryer and served piping hot with our signature house ketchup and creamy garlic dip.", style: TextStyle(fontSize: 14),)
            ],
          )),
          Container(
            color: primaryColor,
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text('\$' + widget.food.price, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          
                          child: IconButton(icon: Icon(Icons.remove), onPressed: () {
                            setState(() {
                              if(count > 0)
                              count--;
                            });
                          },
                          color: Colors.white,),
                        ),
                        Text('$count', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),),
                        Container(
                          
                          child: IconButton(icon: Icon(Icons.add), onPressed: () {
                            setState(() {
                              count++;
                            });
                          },
                          color: Colors.white,),
                        ),
                        ],
                    ),
                  ],),
                ),
                 Padding(
                   padding: const EdgeInsets.all(25.0),
                   child: MyButton(text: 'Add to Cart', onTap: addToCart,),
                 )
                     
              ],
            ),
          )
        ],
      ),
    );
  }
}