import 'package:e_commerce_app/components/my_list_tile.dart';
import 'package:e_commerce_app/pages/intro_page.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //header

          //list tiles of pages
          Column(
            children: [
              Padding(padding: const EdgeInsets.only(top: 90)),
              Icon(
                Icons.shopping_bag,
                size: 80,
                color: Theme.of(context).colorScheme.inversePrimary,
              ),

              SizedBox(height: 50),
              MyListTile(
                text: 'Shop',
                icon: Icons.home,
                onTap: () => Navigator.pushNamed(context, '/Shop_page'),
              ),
              MyListTile(
                text: 'Cart',
                icon: Icons.shopping_cart,
                onTap: () => Navigator.pushNamed(context, '/Cart_page'),
              ),
            ],
          ),

          //exit tile
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: MyListTile(
              text: 'Exit',
              icon: Icons.logout,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const IntroPage()),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
