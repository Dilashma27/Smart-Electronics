
import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/login_page.dart';

class SplashPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();

    Future.delayed(const Duration(seconds: 5), (){
      if(!mounted) return;

      Navigator.pushReplacement(context,
       MaterialPageRoute(builder: (context) => const LoginPage(),
       ),
       );
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 50, 105, 200),

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 120,
                width: 120,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Image.asset(
                  'assets/images/smart_electro_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 25),

              // App Name
              const Text(
                'Smart Electronics',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              // Tagline
              const Text(
                'Your Everyday Tech Store',
                style: TextStyle(
                  fontSize: 14,
                  color: Color(0xFFB8C7DC),
                ),
              ),

              const SizedBox(height: 40),

              // Loading Indicator
              const SizedBox(
                height: 25,
                width: 25,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Color(0xFF00B8D9),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}