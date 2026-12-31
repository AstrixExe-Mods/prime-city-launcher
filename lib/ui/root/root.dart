
import 'package:artplay_launcher/bloc/ui/pager_bloc.dart';
import 'package:artplay_launcher/ui/colors.dart';
import 'package:artplay_launcher/ui/icons.dart';
import 'package:artplay_launcher/ui/servers/servers.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bottom_nav_bar/bottom_nav_bar.dart';

const String appName = 'PrimeCity Online';
const String appSubtitle = 'ROLEPLAY';

const Color accentColor = Color(0xFF00D9FF);
const Color cardColor = Color(0xFF151B24);
const Color backgroundColor = Color(0xFF080C12);

class Root extends StatefulWidget {
  final String title;

  const Root({
    super.key,
    required this.title,
  });

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  @override
  Widget build(BuildContext context) {
    final pager = Provider.of<PagerBloc>(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/ic_launcher_background.png',
            fit: BoxFit.cover,
          ),
          Container(color: const Color(0xDD080C12)),
          StreamBuilder<int>(
            stream: pager.currentPageStream,
            initialData: 0,
            builder: (context, snapshot) {
              final currentPage = snapshot.data ?? 0;

              switch (currentPage) {
                case 0:
                  return PrimeCityHome(
                    onServersTap: () => pager.changePage(1),
                  );
                case 1:
                  return const Servers();
                case 2:
                  return const PrimeCitySettings();
                default:
                  return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
      bottomNavigationBar: StreamBuilder<int>(
        stream: pager.currentPageStream,
        initialData: 0,
        builder: (context, snapshot) {
          final index = snapshot.data ?? 0;

          return BottomNavBar(
            backgroundColor: AppColors.background,
            selectedColor: AppColors.primary,
            selectedIndex: index,
            onTap: pager.changePage,
            items: [
              BottomNavBarItem(
                icon: CustomIcons.gamepad,
                label: 'Home',
              ),
              BottomNavBarItem(
                icon: CustomIcons.dns,
                label: 'Servers',
              ),
              BottomNavBarItem(
                icon: CustomIcons.settings,
                label: 'Settings',
              ),
            ],
          );
        },
      ),
      extendBody: true,
    );
  }
}

class PrimeCityHome extends StatelessWidget {
  final VoidCallback onServersTap;

  const PrimeCityHome({
    super.key,
    required this.onServersTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: accentColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: accentColor.withOpacity(0.4),
                    ),
                  ),
                  child: const Icon(
                    Icons.location_city_rounded,
                    color: accentColor,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        appName,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        appSubtitle,
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 11,
                          letterSpacing: 3,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.notifications_none_rounded,
                  color: Colors.white,
                  size: 27,
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text(
              'WELCOME TO',
              style: TextStyle(
                color: accentColor,
                fontSize: 12,
                letterSpacing: 3,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'YOUR CITY.\nYOUR STORY.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 34,
                height: 1.15,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Experience a new life in PrimeCity.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 28),
            Container(
              height: 190,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF102D3B),
                    Color(0xFF111827),
                    Color(0xFF080C12),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: accentColor.withOpacity(0.3),
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    right: -15,
                    bottom: -20,
                    child: Icon(
                      Icons.location_city_rounded,
                      size: 175,
                      color: accentColor.withOpacity(0.12),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'PRIMECITY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'A WORLD OF POSSIBILITIES',
                          style: TextStyle(
                            color: accentColor,
                            fontSize: 10,
                            letterSpacing: 2,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'GET STARTED',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.dns_rounded,
                        color: accentColor,
                        size: 23,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'MULTIPLAYER SERVER',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Select a server to start your journey.',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 18),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: onServersTap,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text(
                        'SELECT SERVER',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: accentColor,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'EXPLORE PRIME CITY',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _FeatureCard(
                    icon: Icons.groups_rounded,
                    title: 'COMMUNITY',
                    subtitle: 'Meet players',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _FeatureCard(
                    icon: Icons.newspaper_rounded,
                    title: 'NEWS',
                    subtitle: 'Latest updates',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Center(
              child: Text(
                'PRIMECITY ONLINE: ROLEPLAY',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 10,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withOpacity(0.08),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 27),
          const SizedBox(height: 13),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class PrimeCitySettings extends StatelessWidget {
  const PrimeCitySettings({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'SETTINGS',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 25),
            const ListTile(
              leading: Icon(
                Icons.info_outline,
                color: accentColor,
              ),
              title: Text(
                'About PrimeCity Online',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                'RolePlay Launcher',
                style: TextStyle(color: Colors.white54),
              ),
            ),
            const Divider(color: Colors.white12),
            const ListTile(
              leading: Icon(
                Icons.verified_outlined,
                color: accentColor,
              ),
              title: Text(
                'Launcher Version',
                style: TextStyle(color: Colors.white),
              ),
              subtitle: Text(
                '0.1.0',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
