import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final Color color;

  const Category({this.name = 'Unknown', this.icon = Icons.category_outlined , this.color = Colors.grey});
}
