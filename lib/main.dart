import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:restraunt_app/models/shop.dart';
import 'package:restraunt_app/pages/cart_page.dart';
import 'package:restraunt_app/pages/intro_page.dart';
import 'pages/menu_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Shop(), child: const MyApp(),),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Restaurant App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: IntroPage(),
      routes: {
        '/intropage':(context) => const IntroPage(),
        '/menupage': (context) => const MenuPage(),
        '/cartpage': (context) => const CartPage(),
      }
    );
  }
}