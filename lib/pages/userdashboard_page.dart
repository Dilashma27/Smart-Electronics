import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class UserdashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     backgroundColor: Colors.amber[50],
     body: SafeArea(
      child: Container(
        width : 200,
        height: 200,
        alignment : Alignment.center,
        child: const Text('Dashboard'),
        decoration : BoxDecoration(
          shape : BoxShape.circle,
          color: Colors.amberAccent,
          border: Border.all(
            color: Colors.black,
            width: 2,
          )
        )

      ) )
    );
  }
}