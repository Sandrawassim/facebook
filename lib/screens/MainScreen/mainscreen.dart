import 'package:facebook/core/app_colors.dart';
import 'package:facebook/screens/tabs/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int currentTab = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      if (_tabController.index != currentTab) {
        setState(() {
          currentTab = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: false,
        title: Text(
          "Facebook",
          style: TextStyle(
            color: AppColors.darkblue,
            fontSize: 35,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              "assets/icons/plus.svg",
              width: 26,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              "assets/icons/search.svg",
              width: 20,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              "assets/icons/messenger.svg",
              width: 26,
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.darkblue,
          indicatorSize: TabBarIndicatorSize.tab,
          unselectedLabelColor: AppColors.gray,
          tabs: [
            Tab(
              child: SvgPicture.asset(
                "assets/icons/home.svg",
                colorFilter: .mode(
                  currentTab == 0 ? AppColors.primary : AppColors.gray,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Tab(
              child: SvgPicture.asset(
                "assets/icons/video.svg",
                colorFilter: .mode(
                  currentTab == 1 ? AppColors.primary : AppColors.gray,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Tab(
              child: SvgPicture.asset(
                "assets/icons/store.svg",
                colorFilter: .mode(
                  currentTab == 2 ? AppColors.primary : AppColors.gray,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Tab(
              child: SvgPicture.asset(
                "assets/icons/profile.svg",
                colorFilter: .mode(
                  currentTab == 3 ? AppColors.primary : AppColors.gray,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Tab(
              child: SvgPicture.asset(
                "assets/icons/notification.svg",
                colorFilter: .mode(
                  currentTab == 4 ? AppColors.primary : AppColors.gray,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Tab(
              child: CircleAvatar(
                backgroundImage: AssetImage("assets/images/messi.png"),
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          HomeScreen(),
          Center(child: Text("Videos")),
          Center(child: Text("Marketplace")),
          Center(child: Text("Friends")),
          Center(child: Text("Notifications")),
          Center(child: Text("Profile")),
        ],
      ),
    );
  }
}