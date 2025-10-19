import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/theme_controller.dart';
import '../widgets/custom_button.dart';
import 'about_page.dart';
import 'contact_page.dart';

class HomePage extends StatelessWidget {
  final ThemeController themeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🏠 Home Page"),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: themeController.toggleTheme,
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Welcome to Light/Dark Theme Demo!",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: "Go to About Page",
              icon: Icons.info,
              onPressed: () => Get.to(() => AboutPage()),
            ),
            const SizedBox(height: 12),
            CustomButton(
              text: "Go to Contact Page",
              icon: Icons.contact_page,
              color: Colors.green,
              onPressed: () => Get.to(() => ContactPage()),
            ),
          ],
        ),
      ),
    );
  }
}
