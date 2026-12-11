import 'package:material_ui/material_ui.dart';
import 'package:smart_electronics/pages/login_page.dart';

class UserdashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.white,
     body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:[
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(context,
               MaterialPageRoute(builder: (context) => const LoginPage(),
               ),
               );
            },
            icon: const Icon(Icons.arrow_back),
            ),

        ],
      ),
     ),
    );
  }
}