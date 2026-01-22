import 'package:flutter/material.dart';
class DeviceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String status;
  final int percent;
  final Color topColor;
  final Color statusColor;

  const DeviceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.status,
    required this.percent,
    required this.topColor,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black),
        boxShadow: const [
          BoxShadow(
            color: Colors.black,
            offset: Offset(4, 4),
          )
        ],
      ),
      child: Column(
        children: [
          // Top colored area
          Container(
            height: 70,
            decoration: BoxDecoration(
              color: topColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(18),
              ),
            ),
            child: Center(
              child: Icon(icon, size: 28),
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  status,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 8),
              Text('$percent%'),
            ],
          ),
        ],
      ),
    );
  }
}
