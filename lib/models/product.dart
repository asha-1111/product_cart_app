import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final String category;
  final IconData icon;
  final MaterialColor color;

  const Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    required this.icon,
    required this.color,
  });
}
