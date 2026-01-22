import 'package:flutter/material.dart';

class XpBar extends StatelessWidget {
  final int currentXp;
  final int maxXp;

  const XpBar({
    //super.key,
    required this.currentXp,
    required this.maxXp,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = currentXp / maxXp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$currentXp / $maxXp',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 300,
        child:ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
           // minWidth:10,
            backgroundColor: Colors.grey.shade300,
            valueColor: const AlwaysStoppedAnimation(Colors.black),
          ),
        ),),
      ],
    );
  }
}
