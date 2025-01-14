import 'package:flutter/material.dart';

class SidebarModel {
  final String? title;
  final IconData? icon;
  final IconData? selectedIcon;
  final Widget? widget;
  SidebarModel({this.title, this.icon, this.widget, this.selectedIcon});
}