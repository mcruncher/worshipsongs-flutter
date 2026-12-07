import 'dart:io';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:worship_songs/theme.dart';

class CommonNavigationView extends StatelessWidget {
  CommonNavigationView({
    super.key,
    required this._child,
    required this._path,
    this.pageTitle,
  });

  final Widget _child;
  final String _path;
  final String? pageTitle;

  late BuildContext _context;

  @override
  Widget build(BuildContext context) {
    _context = context;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        title: Center(child: Text(pageTitle ?? "")),
        backgroundColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          Padding(padding: const EdgeInsets.only(bottom: 70), child: _child),
          _buildBottomNavigation(),
        ],
      ),
    );
  }

  Align _buildBottomNavigation() => Align(
    alignment: Alignment.bottomCenter,
    child: Container(
      margin: _navigationMargin(),
      padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 4),
      decoration: _navigationBoxDecoration(),
      child: _buildNavigationItems(),
    ),
  );

  EdgeInsets _navigationMargin() {
    var systemGestureInsets = MediaQuery.systemGestureInsetsOf(_context);
    if (Platform.isAndroid &&
        (systemGestureInsets.left == 0 && systemGestureInsets.right == 0)) {
      return const EdgeInsets.all(50);
    }

    return const EdgeInsets.all(20);
  }

  BoxDecoration _navigationBoxDecoration() => BoxDecoration(
    color: Theme.of(_context).colorScheme.tertiary,
    borderRadius: BorderRadius.circular(25),
  );

  Row _buildNavigationItems() => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _buildNavigationItem(icon: FontAwesomeIcons.solidHouse, page: "Home"),
      _buildNavigationItem(icon: FontAwesomeIcons.gear, page: "Settings"),
    ],
  );

  Widget _buildNavigationItem({
    required FaIconData icon,
    required String page,
    String? displayName,
  }) => GestureDetector(
    onTap: () => _context.goNamed(page),
    child: Container(
      height: 50,
      width: 70,
      decoration: _itemBoxDecoration(page),
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        children: [
          _iconNavigationItem(icon, page),
          _textNavigationItem(displayName, page),
        ],
      ),
    ),
  );

  Text _textNavigationItem(String? displayName, String page) => Text(
    displayName ?? page,
    style: TextStyle(
      fontSize: 9,
      color: activeWhite,
      fontWeight: isCurrentPage(page) ? FontWeight.bold : FontWeight.normal,
    ),
  );

  Icon _iconNavigationItem(FaIconData icon, String page) =>
      Icon(icon.data, color: isCurrentPage(page) ? activeWhite : inactiveWhite);

  bool isCurrentPage(String page) => (page == _path);

  BoxDecoration _itemBoxDecoration(String page) => BoxDecoration(
    borderRadius: BorderRadius.circular(22),
    color: isCurrentPage(page) ? Colors.grey.shade800 : Colors.transparent,
  );
}
