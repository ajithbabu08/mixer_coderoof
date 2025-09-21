import 'package:flutter/material.dart';

class FilterOptions extends StatelessWidget {
  const FilterOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      scrollDirection: Axis.horizontal,
      children: [
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Color(0xFFFFF6FE),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextButton.icon(
            onPressed: () {},
            icon: Image.asset(
              'assets/icons/filter.png',
              width: 20,
              height: 20,
              color: Color(0xFF5E1053),
            ),
            label: Text(
              "Filters",
              style: TextStyle(
                color: Color(0xFF7B1FA2),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Color(0xFFFFF6FE),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextButton(
            onPressed: () {},
            child: PopupMenuButton<String>(
              child: Row(
                children: [
                  Text("Age", style: TextStyle(color: Color(0xFF7B1FA2))),
                  Icon(Icons.arrow_drop_down, color: Color(0xFF7B1FA2)),
                ],
              ),
              onSelected: (val) {},
              itemBuilder: (context) => [
                PopupMenuItem(value: "18-25", child: Text("18-25")),
                PopupMenuItem(value: "26-35", child: Text("26-35")),
                PopupMenuItem(value: "36+", child: Text("36+")),
              ],
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Color(0xFFFFF6FE),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextButton(
            onPressed: () {},
            child: PopupMenuButton<String>(
              child: Row(
                children: [
                  Text("Height", style: TextStyle(color: Color(0xFF7B1FA2))),
                  Icon(Icons.arrow_drop_down, color: Color(0xFF7B1FA2)),
                ],
              ),
              onSelected: (val) {},
              itemBuilder: (context) => [
                PopupMenuItem(value: "150-160cm", child: Text("150-160cm")),
                PopupMenuItem(value: "161-170cm", child: Text("161-170cm")),
                PopupMenuItem(value: "171cm+", child: Text("171cm+")),
              ],
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: Color(0xFFFFF6FE),
            borderRadius: BorderRadius.circular(24),
          ),
          child: TextButton(
            onPressed: () {},
            child: PopupMenuButton<String>(
              child: Row(
                children: [
                  Text("Habit", style: TextStyle(color: Color(0xFF7B1FA2))),
                  Icon(Icons.arrow_drop_down, color: Color(0xFF7B1FA2)),
                ],
              ),
              onSelected: (val) {},
              itemBuilder: (context) => [
                PopupMenuItem(value: "Smoking", child: Text("Smoking")),
                PopupMenuItem(value: "Drinking", child: Text("Drinking")),
                PopupMenuItem(value: "None", child: Text("None")),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
