import 'package:flutter/foundation.dart';
import '../cart_service.dart';
import '../models/product.dart';

class CartItem {
  final Product product;
  final int quantity;
  final String? sizeLabel;
  final int unitPrice;
  final String? note;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.sizeLabel,
    int? unitPrice,
    this.note,
  }) : unitPrice = unitPrice ?? product.price;

  int get total => unitPrice * quantity;
}

class CartManager extends ChangeNotifier {
  CartManager._() {
    CartService.instance.lines.addListener(notifyListeners);
  }

  static final CartManager instance = CartManager._();

  CartService get _service => CartService.instance;

  List<CartItem> get items => List.unmodifiable(
        _service.lines.value.map(
          (l) => CartItem(
            product: l.product,
            quantity: l.quantity,
            sizeLabel: l.sizeLabel,
            unitPrice: l.unitPrice,
            note: l.note,
          ),
        ),
      );

  int get totalQuantity => _service.totalItems;

  int get subtotal => _service.totalPrice;

  void add(Product product) => _service.add(product, 1);

  void increase(CartItem item) => _service.setQuantity(
        item.product,
        item.quantity + 1,
        sizeLabel: item.sizeLabel,
        note: item.note,
      );

  void decrease(CartItem item) => _service.setQuantity(
        item.product,
        item.quantity - 1,
        sizeLabel: item.sizeLabel,
        note: item.note,
      );

  void remove(CartItem item) => _service.remove(
        item.product,
        sizeLabel: item.sizeLabel,
        note: item.note,
      );

  void clear() => _service.clear();
}
