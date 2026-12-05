import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:product_cart_app/models/product.dart';
import 'package:product_cart_app/providers/cart_provider.dart';

void main() {
  const p2000 = Product(
    id: 100,
    name: 'Test 2000',
    price: 2000,
    category: 'Test',
    icon: Icons.star,
    color: Colors.blue,
  );
  const p1500 = Product(
    id: 101,
    name: 'Test 1500',
    price: 1500,
    category: 'Test',
    icon: Icons.star,
    color: Colors.blue,
  );

  test('no discount when subtotal is exactly 2000', () {
    final cart = CartProvider()..addToCart(p2000);
    expect(cart.subtotal, 2000);
    expect(cart.discount, 0);
    expect(cart.finalTotal, 2000);
  });

  test('10% discount when subtotal is above 2000', () {
    final cart = CartProvider()
      ..addToCart(p1500)
      ..addToCart(p1500);
    expect(cart.totalItems, 2);
    expect(cart.subtotal, 3000);
    expect(cart.discount, 300);
    expect(cart.finalTotal, 2700);
  });

  test('increase, decrease, remove and clear', () {
    final cart = CartProvider()..addToCart(p1500);
    cart.increaseQuantity(101);
    expect(cart.items.first.quantity, 2);
    cart.decreaseQuantity(101);
    cart.decreaseQuantity(101); // stays at 1
    expect(cart.items.first.quantity, 1);
    cart.addToCart(p2000);
    cart.removeItem(101);
    expect(cart.items.length, 1);
    cart.clearCart();
    expect(cart.isEmpty, true);
  });
}
