import 'package:accountmanager/app/common/theme/app_theme.dart';
import 'package:accountmanager/app/features/all_accounts/views/all_accounts_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../add_account/views/add_account_page.dart';
import '../widgets/main_drawer.dart';

class LandingPage extends StatefulWidget {
  @override
  _LandingPageState createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Tab> myTabs = <Tab>[
    Tab(text: 'Accounts'),
    Tab(text: 'Tab 2'),
    Tab(text: 'Tab 3'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: myTabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MainDrawer(),
      appBar: AppBar(
        title: const Text("Accountera"),
        backgroundColor: AppTheme.primaryColor,
        bottom: TabBar(
          controller: _tabController,
          tabs: myTabs,
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          AccountsView(),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.show_chart,
                    size: 64, color: AppTheme.primaryColor.withOpacity(0.3)),
                const SizedBox(height: 16),
                const Text('Coming Soon',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary)),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.settings,
                    size: 64, color: AppTheme.primaryColor.withOpacity(0.3)),
                const SizedBox(height: 16),
                const Text('Coming Soon',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textSecondary)),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Get.to(() => AddAccountPage());
        },
        backgroundColor: AppTheme.secondaryColor,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Account'),
      ),
    );
  }
}
