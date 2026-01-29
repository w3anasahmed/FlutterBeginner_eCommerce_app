import 'package:e_commerce_app/components/my_button.dart';
import 'package:flutter/material.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //app logo
            Icon(
              Icons.shopping_bag,
              size: 100,
              color: Theme.of(context).colorScheme.inversePrimary,
            ),
            SizedBox(height: 20),
            //title
            Text(
              'E-Commerce App',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                // color: Theme.of(context).colorScheme.inversePrimary,
              ),
            ),
            SizedBox(height: 6),

            //sub title
            Text(
              'Your one-stop shop for all your needs',
              style: TextStyle(
                fontSize: 16,
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),

            SizedBox(height: 30),

            //get started button
            MyButton(
              onTap: () {
                Navigator.pushNamed(context, '/Shop_page');
              },
              child: Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
    );
  }
}
