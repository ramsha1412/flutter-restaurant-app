import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:restraunt_app/components/button.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(255, 141, 52, 45),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                const SizedBox(height: 25,),
                Text("CRAVE CLUB",
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 30,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 25),
                Padding(
                  padding: const EdgeInsets.all(50.0),
                  child: Image.asset('lib/images/burger.png')
                  ),
                const SizedBox(height: 25),
                Text("HIT THE SPOT",
                  style: GoogleFonts.dmSerifDisplay(
                    fontSize: 44,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "No boring bites, no long waits. Just hot, messy, feel-good fast food crafted to hit the spot every single time.",
                    style: GoogleFonts.dmSerifDisplay(
                      fontSize: 12,
                      color: Colors.grey[300],
                    ),
                ),
                MyButton(
                  text: "Get Started", 
                  onTap: () {
                    Navigator.pushNamed(context, '/menupage');
                  })
              ],),
          ),
        ),
      ),
    );
  }
}