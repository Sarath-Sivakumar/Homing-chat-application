import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/pages/calls_page.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/pages/messages_page.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/pages/profile_page.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/pages/search_page.dart';
import 'package:homing/Presentation/widgets/specialwidgets/ui/dotNavigation.dart';

import '../../controllers/profile_controller.dart';

class Homepage extends StatefulWidget {
  const Homepage({Key? key}) : super(key: key);

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> with WidgetsBindingObserver {

  @override
  void initState() {
    setUserStatus();

    super.initState();

    ///IDK what this do fr
    SystemChannels.lifecycle.setMessageHandler((msg) async {
      if (msg == AppLifecycleState.paused.toString() ||
          msg == AppLifecycleState.inactive.toString()) {
        // Set the user status to "offline" when the app is paused or in the background
        ProfileController().setOffline();
      } else if (msg == AppLifecycleState.resumed.toString()) {
        // Set the user status to "online" when the app is resumed
        setUserStatus();
      }
      return null;
    });
  }

  @override
  void dispose() {
    super.dispose();
    ProfileController().setOffline();
  }

  int _selectedIndex = 0;

  final List<Widget> _fragments = [
    const Messages_page(),
    const Calls_page(),
    const SearchPage(),
    const Profile_page(),
  ];

  void _onItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  ///Set Online Status
  Future<void> setUserStatus() async {
    {
      try {
        ProfileController().setOnline();
      } catch (e) {
        rethrow;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: _fragments[_selectedIndex],
      extendBody: true,
      bottomNavigationBar: CustomDotNavigationBar(
        selectedIndex: _selectedIndex,
        onItemSelected: _onItemSelected,
      ),
    );
  }
}
