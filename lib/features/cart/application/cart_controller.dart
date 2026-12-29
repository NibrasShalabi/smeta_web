import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../domain/cart_entry.dart';

part 'cart_controller.g.dart';

@Riverpod(keepAlive: true)
class CartController extends _$CartController {
  @override
  List<CartEntry> build() => [];

  void add(CartEntry entry) {
    final idx = state.indexWhere((e) => e.key == entry.key);
    if (idx < 0) {
      state = [...state, entry];
      return;
    }
    final updated = [...state];
    updated[idx] = updated[idx].copyWith(quantity: updated[idx].quantity + entry.quantity);
    state = updated;
  }

  void updateQuantity(String key, int qty) {
    if (qty <= 0) return remove(key);
    state = [for (final e in state) if (e.key == key) e.copyWith(quantity: qty) else e];
  }

  void remove(String key) => state = state.where((e) => e.key != key).toList();

  double get total => state.fold(0, (sum, e) => sum + e.lineTotal);
}
