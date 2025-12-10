import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../providers/cart_provider.dart';
import '../services/auth_service.dart';

import 'detail_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  final String name;

  const HomePage({super.key, required this.name});

  // 🔥 MENU MANUAL
  final List<Map<String, dynamic>> manualMenu = const [
    {
      "name": "Espresso",
      "price": 12000,
      "image": "assets/images/espreso.png"
    },
    {
      "name": "Cappuccino",
      "price": 18000,
      "image": "assets/images/cappucino.png"
    },
    {
      "name": "Latte",
      "price": 20000,
      "image": "assets/images/latte.png"
    },
    {
      "name": "Mocha",
      "price": 22000,
      "image": "assets/images/mocha.png"
    },
    {
      "name": "Caramel Macchiato",
      "price": 25000,
      "image": "assets/images/caramel.png"
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 102, 255),
        title: Text("Welcome, $name ☕"),
        actions: [
          // SWITCH THEME
          IconButton(
            icon: Icon(theme.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            color: Colors.white,
            onPressed: () => theme.toggleTheme(),
          ),

          // CART BUTTON
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => CartPage()),
                  );
                },
              ),
              if (cart.totalItems > 0)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 8, 0, 255),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      cart.totalItems.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ),
                ),
            ],
          ),

          // PROFILE
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              );
            },
          ),

          // LOGOUT
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await AuthService().logout();

              if (!context.mounted) return;

              Navigator.pushReplacementNamed(context, "/login");
            },
          ),
        ],
      ),

      // 🔥 MENU MANUAL TANPA FIRESTORE
      body: ListView.builder(
        itemCount: manualMenu.length,
        itemBuilder: (context, i) {
          final data = manualMenu[i];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.network(
                data["image"],
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),

              title: Text(data["name"]),
              subtitle: Text("Rp ${data["price"]}"),
              trailing: const Icon(Icons.chevron_right),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(menu: data),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
