import 'package:material_ui/material_ui.dart';

/// Definition of menu item used in call details.
class NetSightCallDetailsMenuItem {
  const NetSightCallDetailsMenuItem(this.title, this.iconData);

  final String title;
  final IconData iconData;
}

/// Definition of all call details menu item types.
enum NetSightCallDetailsMenuItemType { sort, delete, stats, save }
