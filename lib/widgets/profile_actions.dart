import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProfileActions extends StatelessWidget {
  const ProfileActions({super.key});

  Widget actionItem(IconData icon, String title) {
    return SizedBox(
      width: 110,
      child: Column(
        children: [
          Container(
            width: 110,
            height: 65,
            decoration: BoxDecoration(
              color: AppColors.lightGrey,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Center(
              child: Icon(
                icon,
                size: 30,
                color: AppColors.dark,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(
        dragDevices: {
          PointerDeviceKind.touch,
          PointerDeviceKind.mouse,
          PointerDeviceKind.trackpad,
        },
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            actionItem(Icons.notifications_none, 'Уведомления'),
            const SizedBox(width: 12),
            actionItem(Icons.inventory_2_outlined, 'Заказы'),
            const SizedBox(width: 12),
            actionItem(Icons.favorite_border, 'Избранное'),
            const SizedBox(width: 12),
            actionItem(
              Icons.account_balance_wallet_outlined,
              '100 000 Баллов',
            ),
          ],
        ),
      ),
    );
  }
}
