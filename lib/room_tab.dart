import 'package:flutter/material.dart';

class RoomTabs extends StatefulWidget {
  const RoomTabs({super.key});

  @override
  State<RoomTabs> createState() => _RoomTabsState();
}

class _RoomTabsState extends State<RoomTabs> {
  int selectedIndex = 0;

  final List<String> rooms = [
    'Living room',
    'Bathroom',
    'Kitchen',
    'Bedroom',
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 4,
      children: List.generate(rooms.length, (index) {
        return ChoiceChip(
          label: Text(rooms[index]),
          selected: selectedIndex == index,
          showCheckmark: false,
          selectedColor: Colors.black,
          backgroundColor: Colors.white,
          labelStyle: TextStyle(
            color: selectedIndex == index
                ? Colors.white
                : Colors.black,
          ),
          shape: StadiumBorder(
            side: BorderSide(color: Colors.black),
          ),
          onSelected: (_) {
            setState(() {
              selectedIndex = index;
            });
          },
        );
      }),
    );
  }
}
