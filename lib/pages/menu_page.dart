import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Icon(
          Icons.menu,
          color: Colors.grey[900],

        ),
        title: Text('Menu', style: TextStyle(color: Colors.grey[900],)),
      ),
      body: Column(children: [
        
      ],),
    );
  }
}