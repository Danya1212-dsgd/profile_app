
import 'package:flutter/material.dart';

class PromoCard extends StatelessWidget {
  final Color color;
  final String subtitle;
  final String title;
  final IconData icon;

  const PromoCard({
    super.key,
    required this.color,
    required this.subtitle,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      height: 175,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Icon(
                icon,
                color: Colors.white.withValues(alpha: 0.9),
                size: 65,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
