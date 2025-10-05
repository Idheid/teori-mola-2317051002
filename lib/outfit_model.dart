import 'package:flutter/material.dart';

class Outfit {
  final String name;
  final String description;
  final String imagePath;
  final double rating;
  final String reviews;
  final List<OutfitItem> items;

  Outfit({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.rating,
    required this.reviews,
    required this.items,
  });
}

class OutfitItem {
  final String name;
  final String brand;
  final double price;
  final String imagePath;
  final List<String> availableSizes;
  final List<Color> availableColors;
  final String description;

  OutfitItem({
    required this.name,
    required this.brand,
    required this.price,
    required this.imagePath,
    required this.availableSizes,
    required this.availableColors,
    this.description = 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
  });
}
