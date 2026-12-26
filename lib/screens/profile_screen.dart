
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../widgets/profile_header.dart';
import '../widgets/user_card.dart';
import '../widgets/profile_actions.dart';
import '../widgets/promo_card.dart';
import '../widgets/menu_item.dart';
import 'about_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool showAbout = false;

  void openAbout() {
    setState(() {
      showAbout = true;
    });
  }

  void closeAbout() {
    setState(() {
      showAbout = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 430),
            child: SizedBox.expand(
              child: Column(
                children: [
                  if (showAbout)
                    AboutScreen(onClose: closeAbout)
                  else ...[
                    const ProfileHeader(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  const UserCard(),
                                  const SizedBox(height: 16),
                                  const ProfileActions(),
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                              color: AppColors.divider,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Акции и подборки',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: const [
                                        PromoCard(
                                          color: Color(0xFF16A5E8),
                                          subtitle: 'Только для вас',
                                          title:
                                              'Скидка 10% на весь каталог товаров',
                                          icon: Icons.lightbulb_outline,
                                        ),
                                        SizedBox(width: 12),
                                        PromoCard(
                                          color: Color(0xFFF04463),
                                          subtitle: 'Только сегодня',
                                          title:
                                              'Специальные предложения',
                                          icon: Icons.shopping_bag_outlined,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Divider(
                              height: 1,
                              color: AppColors.divider,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 12,
                              ),
                              child: Column(
                                children: [
                                  MenuItem(
                                    icon: Icons.location_on_outlined,
                                    title: 'Аптеки в вашем городе',
                                    onTap: () {},
                                  ),
                                  MenuItem(
                                    icon: Icons.info_outline,
                                    title: 'О приложении',
                                    onTap: openAbout,
                                  ),
                                  MenuItem(
                                    icon: Icons.delete_outline,
                                    title: 'Полностью удалить профиль',
                                    onTap: () {},
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
