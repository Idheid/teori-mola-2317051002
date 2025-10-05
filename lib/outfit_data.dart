import 'package:flutter/material.dart';
import 'package:myapp/outfit_model.dart';

final Outfit officeLook = Outfit(
  name: 'Business Casual',
  description: 'Look profesional yang cocok untuk meeting atau acara bisnis. Terlihat formal namun tidak kaku.',
  imagePath: 'https://via.placeholder.com/400x500?text=Business+Casual',
  rating: 4.8,
  reviews: '1.2k suka',
  items: [
    OutfitItem(
        name: 'Navy Blazer',
        brand: 'Mango',
        price: 899000,
        imagePath: 'https://via.placeholder.com/100x100?text=Navy+Blazer',
        availableSizes: ['S', 'M', 'L', 'XL'],
        availableColors: [Colors.blue.shade800, Colors.black, Colors.grey.shade700]),
    OutfitItem(
        name: 'White Blouse',
        brand: 'Uniqlo',
        price: 399000,
        imagePath: 'https://via.placeholder.com/100x100?text=White+Blouse',
        availableSizes: ['S', 'M', 'L'],
        availableColors: [Colors.white, Colors.pink.shade100, Colors.blue.shade100]),
    OutfitItem(
        name: 'Black Trousers',
        brand: 'Zara',
        price: 599000,
        imagePath: 'https://via.placeholder.com/100x100?text=Black+Trousers',
        availableSizes: ['38', '40', '42', '44'],
        availableColors: [Colors.black, Colors.grey.shade800]),
  ],
);

final Outfit casualChicLook = Outfit(
  name: 'Casual Chic Look',
  description: 'Gaya santai namun tetap terlihat modis untuk hangout di akhir pekan.',
  imagePath: 'https://via.placeholder.com/400x500?text=Casual+Chic',
  rating: 4.7,
  reviews: '2.5k suka',
  items: [
    OutfitItem(
      name: 'Oversized T-Shirt',
      brand: 'H&M',
      price: 299000,
      imagePath: 'https://via.placeholder.com/100x100?text=T-Shirt',
      availableSizes: ['S', 'M', 'L'],
      availableColors: [Colors.white, Colors.black, Colors.grey],
    ),
    OutfitItem(
      name: 'Ripped Jeans',
      brand: 'Pull & Bear',
      price: 699000,
      imagePath: 'https://via.placeholder.com/100x100?text=Ripped+Jeans',
      availableSizes: ['28', '30', '32'],
      availableColors: [Colors.blue.shade300, Colors.black],
    ),
    OutfitItem(
      name: 'White Sneakers',
      brand: 'Converse',
      price: 999000,
      imagePath: 'https://via.placeholder.com/100x100?text=Sneakers',
      availableSizes: ['39', '40', '41'],
      availableColors: [Colors.white],
    ),
  ],
);

final Outfit streetStyle = Outfit(
  name: 'Street Style',
  description: 'Tampil beda dan ekspresif dengan gaya urban yang keren.',
  imagePath: 'https://via.placeholder.com/400x500?text=Street+Style',
  rating: 4.9,
  reviews: '3.1k suka',
  items: [
    OutfitItem(
      name: 'Graphic Hoodie',
      brand: 'Stussy',
      price: 1299000,
      imagePath: 'https://via.placeholder.com/100x100?text=Hoodie',
      availableSizes: ['M', 'L', 'XL'],
      availableColors: [Colors.black, Colors.purple.shade300],
    ),
    OutfitItem(
      name: 'Cargo Pants',
      brand: 'Carhartt',
      price: 1599000,
      imagePath: 'https://via.placeholder.com/100x100?text=Cargo+Pants',
      availableSizes: ['30', '32', '34'],
      availableColors: [Colors.green.shade800, Colors.black],
    ),
    OutfitItem(
      name: 'High-Top Sneakers',
      brand: 'Nike',
      price: 2199000,
      imagePath: 'https://via.placeholder.com/100x100?text=High-Tops',
      availableSizes: ['42', '43', '44'],
      availableColors: [Colors.red, Colors.black, Colors.white],
    ),
  ],
);
