import 'package:flutter/material.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: const Color(0xff1B2559),
      child: Column(
        children: [

          const SizedBox(height: 30),

          const CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.school,
              size: 40,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            "Bé Học Giỏi",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),

          const SizedBox(height: 40),

          menuItem(Icons.home, "Trang chủ"),

          menuItem(Icons.calculate, "Toán"),

          menuItem(Icons.menu_book, "Tiếng Việt"),

          menuItem(Icons.language, "Tiếng Anh"),

          menuItem(Icons.psychology, "IQ"),

          menuItem(Icons.star, "Thành tích"),
        ],
      ),
    );
  }

  static Widget menuItem(
      IconData icon,
      String title,
      ) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
      onTap: () {},
    );
  }
}