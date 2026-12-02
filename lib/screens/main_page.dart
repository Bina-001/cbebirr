import 'package:cbebirrbybr7/constants.dart';
import 'package:cbebirrbybr7/screens/home_page.dart';
import 'package:cbebirrbybr7/screens/tabs.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _index = 0;

  static const _pages = <Widget>[
    HomePage(),
    CardsPage(),
    BanksPage(),
    ServicesPage(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        color: kPurple,
        height: 50,
        index: _index,
        items: const [
          CurvedNavigationBarItem(
              child: Icon(FontAwesomeIcons.houseUser, color: Colors.white)),
          CurvedNavigationBarItem(
              child: Icon(FontAwesomeIcons.creditCard, color: Colors.white)),
          CurvedNavigationBarItem(
              child: Icon(FontAwesomeIcons.buildingColumns, color: Colors.white)),
          CurvedNavigationBarItem(
              child: Icon(FontAwesomeIcons.grip, color: Colors.white)),
          CurvedNavigationBarItem(
              child: Icon(FontAwesomeIcons.elementor, color: Colors.white)),
        ],
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
