
import 'package:flutter/material.dart';

class ProductSize {
  final String label;
  final int? price;
  final IconData icon;
  final Color iconColor;
  final String? image;
  final List<CrustOption> crusts;
  final int? toppingPrice;
  final bool hasToppings;

  const ProductSize(
    this.label, {
    this.price,
    this.icon = Icons.shopping_bag,
    this.iconColor = const Color(0xFFF0B429),
    this.image,
    this.crusts = const [],
    this.toppingPrice,
    this.hasToppings = true,
  });
}

class CrustOption {
  final String name;
  final int price; 
  final String? image;

  const CrustOption(this.name, {this.price = 0, this.image});
}

class PromoItem {
  final String name;
  final String? image;
  final Color imageColor;
  final IconData imageIcon;

  final String size;
  final IconData sizeIcon;
  final Color sizeIconColor;
  final String? sizeImage;

  final String? crust;

  const PromoItem(
    this.name, {
    this.image,
    this.imageColor = const Color(0xFFB9BEC6),
    this.imageIcon = Icons.local_pizza,
    this.size = '1 Piece',
    this.sizeIcon = Icons.shopping_bag,
    this.sizeIconColor = const Color(0xFFF0B429),
    this.sizeImage,
    this.crust,
  });

  String get crustName => crust ?? name;
}
class Topping {
  final String name;

  final bool free;

  final int? price;

  final Color color;

  final String? image;

  const Topping(
    this.name, {
    this.free = true,
    this.price,
    this.color = const Color(0xFFCDA27B),
    this.image,
  });
}

class Product {
  final String name;
  final String description;
  final int price;
  final int? originalPrice;
  final bool customizable;

  final String? imageUrl;

  final Color imageColor;
  final IconData imageIcon;
  final String? image;

  final List<ProductSize> sizes;

  final int defaultSize;

  final String? crust;

  final List<PromoItem> promoItems;

  final List<Topping> toppings;

  final int maxToppings;

  final int toppingPrice;

  const Product({
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    this.customizable = true,
    this.imageUrl,
    this.imageColor = const Color(0xFFFF7A2F),
    this.imageIcon = Icons.local_pizza,
    this.image,
    this.sizes = const [],
    this.defaultSize = 0,
    this.crust,
    this.promoItems = const [],
    this.toppings = const [],
    this.maxToppings = 11,
    this.toppingPrice = 8182,
  });

  List<ProductSize> get sizeOptions =>
      sizes.isEmpty ? const [ProductSize('1 Piece')] : sizes;

  String get crustName => crust ?? name;
}