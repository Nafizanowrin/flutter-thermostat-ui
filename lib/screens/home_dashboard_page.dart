import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../models/room.dart';
import '../widgets/thermostat_card.dart';
import '../widgets/room_card.dart';
import '../widgets/mode_actions_row.dart';
import '../theme/app_colors.dart';

class HomeDashboardPage extends StatefulWidget {
  const HomeDashboardPage({super.key});

  @override
  State<HomeDashboardPage> createState() => _HomeDashboardPageState();
}

class _HomeDashboardPageState extends State<HomeDashboardPage> {
  final List<Room> rooms = const [
    Room(
      name: "Bedroom", setTemp: 20.5, insideNow: 10.5, cardColor: AppColors.bedroom, // #2E1A09
    ),
    Room(
      name: "Kitchen", setTemp: 24.5, insideNow: 9.0, cardColor: AppColors.kitchen, // #2E0C0C
    ),
    Room(
      name: "Upstairs", setTemp: 15.5, insideNow: 13.5, cardColor: AppColors.upstairs, // #092610
    ),
    Room(
      name: "Downstairs", setTemp: 14.0, insideNow: 0.0, isOff: true, cardColor: AppColors.downstairs, // #1C1C1E
    ),
  ];

  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final w = size.width;

    final horizontalPadding = (w < 360) ? 12.0 : 16.0; // Better padding for small phones + large devices

    return Scaffold(
      extendBody: true, 
      backgroundColor: AppColors.bg,

      // Platform specific bottom navigation
      bottomNavigationBar: Platform.isIOS
          ? CupertinoTabBar(
              backgroundColor: AppColors.secondary,
              activeColor: const Color(0xFF1E88FF),
              inactiveColor: Colors.white54,
              currentIndex: selectedTab,
              onTap: (i) => setState(() => selectedTab = i),
              items: const [
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.house_fill),
                  label: "Home",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.chart_bar),
                  label: "Insights",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.gear),
                  label: "Settings",
                ),
                BottomNavigationBarItem(
                  icon: Icon(CupertinoIcons.line_horizontal_3),
                  label: "More",
                ),
              ],
            )
          : BottomNavigationBar(
              backgroundColor: AppColors.secondary,
              selectedItemColor: const Color(0xFF1E88FF),
              unselectedItemColor: Colors.white54,
              type: BottomNavigationBarType.fixed,
              currentIndex: selectedTab,
              onTap: (i) => setState(() => selectedTab = i),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Insights"),
                BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
                BottomNavigationBarItem(icon: Icon(Icons.menu), label: "More"),
              ],
            ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(horizontalPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Home", style: TextStyle(color: Colors.white54)),
              const SizedBox(height: 6),
              const Text(
                "My home",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 14),

              //  Main thermostat 
              ThermostatCard(
                title: "Living room",
                initialTemp: 21.5,
                insideNow: 12.5,
                minTemp: 5,
                maxTemp: 35,
                onChanged: (v) {
                  // later: call API/device update
                },
              ),

              const SizedBox(height: 14),

              // Responsive grid:
              // small phone = 1 column, normal = 2, tablet = 3
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  final crossAxisCount = width < 360
                      ? 1
                      : width < 700
                          ? 2
                          : 3;

                  final childAspectRatio = crossAxisCount == 1 ? 2.6 : 1.25;

                  return GridView.builder( // shows roomcard(room:rooms[i])
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: rooms.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemBuilder: (context, i) => RoomCard(room: rooms[i]),
                  );
                },
              ),

              const SizedBox(height: 14),

              //  Action row
              const ModeActionsRow(),
              
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
