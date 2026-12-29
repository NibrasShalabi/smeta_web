import 'package:flutter/material.dart';
import '../../../catalog/catalog/domain/product.dart';
import '../../../catalog/catalog/presentation/pages/catalog_page.dart';

class RentalPage extends StatelessWidget {
  const RentalPage({super.key});

  @override
  Widget build(BuildContext context) => const CatalogPage(type: ProductType.rental);
}
