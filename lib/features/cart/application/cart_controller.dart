import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/cart_entry.dart';

part 'cart_controller.g.dart';

@riverpod
class CartController extends _$CartController {
  @override
  List<CartEntry> build() => [];

  void add(CartEntry entry) {
    final idx = state.indexWhere((e) => e.name == entry.name);
    if (idx >= 0) {
      final updated = [...state];
      updated[idx] = updated[idx].copyWith(quantity: updated[idx].quantity + entry.quantity);
      state = updated;
    } else {
      state = [...state, entry];
    }
  }

  void updateQuantity(String name, int qty) {
    if (qty <= 0) return remove(name);
    state = [for (final e in state) if (e.name == name) e.copyWith(quantity: qty) else e];
  }

  void remove(String name) => state = state.where((e) => e.name != name).toList();

  double get total => state.fold(0, (sum, e) => sum + e.price * e.quantity);
}