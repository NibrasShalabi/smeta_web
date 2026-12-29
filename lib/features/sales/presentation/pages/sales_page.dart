import 'package:flutter/material.dart';
import '../../../catalog/catalog/domain/product.dart';
import '../../../catalog/catalog/presentation/pages/catalog_page.dart';

class SalesPage extends StatelessWidget {
  const SalesPage({super.key});

  @override
  Widget build(BuildContext context) => const CatalogPage(type: ProductType.sale);
}
