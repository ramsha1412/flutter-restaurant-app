import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {
  final String text;
  final void Function()? onTap;
  const MyButton({
    super.key,
    required this.text,
    required this.onTap,
    });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: const Color.fromARGB(255, 156, 90, 85), borderRadius: BorderRadius.circular(15)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(color: Colors.white),),
              const SizedBox(width: 10,),
                Icon(Icons.arrow_forward, color: Colors.white,)
            ],
          ),
        ),
      ),
    );
  }
}