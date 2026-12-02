import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:restraunt_app/models/food.dart';

class FoodTile extends StatelessWidget {
  final Food food;
  final void Function()? onTap;
  
  const FoodTile({super.key,
  required this.food,
  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.asset(food.imagePath, height: 140,),
              Text(food.name, style: GoogleFonts.dmSerifDisplay(fontSize: 18),),
              SizedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                Text('\$' + food.price),
                
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber,),
                    Text(food.rating),
                  ],
                )
                
               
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