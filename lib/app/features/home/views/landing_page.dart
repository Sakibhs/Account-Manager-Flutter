import 'package:accountmanager/app/data/static_color_constant.dart';
import 'package:accountmanager/app/features/all_accounts/views/all_accounts_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../add_account/views/add_account_page.dart';
import '../widgets/main_drawer.dart';

class LandingPage extends StatefulWidget {
  @override
  _LandingPageState createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> with SingleTickerProviderStateMixin {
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
        title: Text("Accountera", style: TextStyle(color: Colors.white),),
        backgroundColor: StaticColorConstant.primaryColor,
        bottom: TabBar(
          controller: _tabController,
          tabs: myTabs,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey[400],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
         AccountsView(),
          Center(child: Text("Page 2")),
          Center(child: Text("Page 3")),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
         Get.to(() => AddAccountPage());
        },
        backgroundColor: Colors.deepOrangeAccent,
        child: Icon(Icons.person_add, color: Colors.white),
      ),
    );
  }
}
