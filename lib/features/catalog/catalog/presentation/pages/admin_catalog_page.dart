import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/admin/admin_scaffold.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';
import '../../../catalog/domain/product.dart';
import '../../../catalog/domain/filter_category.dart';
import '../../../catalog/application/products_controller.dart';
import '../../../catalog/application/filter_categories_controller.dart';


class AdminCatalogPage extends ConsumerStatefulWidget {
  const AdminCatalogPage({super.key});
  @override
  ConsumerState<AdminCatalogPage> createState() => _AdminCatalogPageState();
}

class _AdminCatalogPageState extends ConsumerState<AdminCatalogPage> with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: 2, vsync: this);

  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      title: 'المنتجات والفلاتر',
      body: Column(children: [
        TabBar(
          controller: _tabs,
          labelColor: AppColors.gold, unselectedLabelColor: AppColors.textSecondary, indicatorColor: AppColors.gold,
          tabs: const [Tab(text: 'المنتجات'), Tab(text: 'الفلاتر')],
        ),
        const SizedBox(height: 20),
        Expanded(child: TabBarView(controller: _tabs, children: const [_ProductsTab(), _FiltersTab()])),
      ]),
    );
  }
}

class _ProductsTab extends ConsumerWidget {
  const _ProductsTab();

  void _openForm(BuildContext context, WidgetRef ref, {Product? existing}) {
    final name = TextEditingController(text: existing?.name);
    final desc = TextEditingController(text: existing?.description);
    final price = TextEditingController(text: existing?.price.toString());
    ProductType type = existing?.type ?? ProductType.rental;
    final categories = ref.read(filterCategoriesControllerProvider);
    final selected = <String, String?>{for (final c in categories) c.id: existing?.filterValues[c.id]};

    showDialog(context: context, builder: (ctx) => StatefulBuilder(builder: (ctx, setState) => AlertDialog(
      backgroundColor: AppColors.navySurface,
      title: Text(existing == null ? 'إضافة منتج' : 'تعديل منتج', style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
      content: SizedBox(width: 400, child: SingleChildScrollView(child: Column(children: [
        AdminTextField(label: 'الاسم', controller: name),
        const SizedBox(height: 12),
        AdminTextField(label: 'الوصف', controller: desc, maxLines: 3),
        const SizedBox(height: 12),
        AdminTextField(label: 'السعر', controller: price, keyboardType: TextInputType.number),
        const SizedBox(height: 12),
        DropdownButtonFormField<ProductType>(
          initialValue: type, dropdownColor: AppColors.navySurface,
          decoration: const InputDecoration(labelText: 'النوع'),
          items: const [DropdownMenuItem(value: ProductType.rental, child: Text('تأجير')), DropdownMenuItem(value: ProductType.sale, child: Text('بيع'))],
          onChanged: (v) => setState(() => type = v!),
        ),
        for (final c in categories) ...[
          const SizedBox(height: 12),
          DropdownButtonFormField<String?>(
            initialValue: selected[c.id], dropdownColor: AppColors.navySurface,
            decoration: InputDecoration(labelText: c.name),
            items: [const DropdownMenuItem(value: null, child: Text('بدون')), for (final opt in c.options) DropdownMenuItem(value: opt, child: Text(opt))],
            onChanged: (v) => setState(() => selected[c.id] = v),
          ),
        ],
      ]))),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
        AppButton.primary(label: 'حفظ', onPressed: () {
          final filterValues = {for (final e in selected.entries) if (e.value != null) e.key: e.value!};
          final product = Product(
            id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            name: name.text.trim(), description: desc.text.trim(),
            price: double.tryParse(price.text) ?? 0, type: type, filterValues: filterValues,
          );
          existing == null ? ref.read(productsControllerProvider.notifier).add(product) : ref.read(productsControllerProvider.notifier).update(product);
          Navigator.pop(ctx);
        }),
      ],
    )));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final products = ref.watch(productsControllerProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      AppButton.primary(label: '+ إضافة منتج', onPressed: () => _openForm(context, ref)),
      const SizedBox(height: 20),
      Expanded(child: ListView(children: [
        for (final p in products)
          Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(p.name, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                Text('#${p.id} · ${p.type == ProductType.rental ? "تأجير" : "بيع"} · ${p.price.round()}', style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.textSecondary)),
              ])),
              IconButton(icon: const Icon(Icons.edit, color: AppColors.gold, size: 20), onPressed: () => _openForm(context, ref, existing: p)),
              IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20), onPressed: () => ref.read(productsControllerProvider.notifier).remove(p.id)),
            ]),
          ),
      ])),
    ]);
  }
}

class _FiltersTab extends ConsumerWidget {
  const _FiltersTab();

  void _openForm(BuildContext context, WidgetRef ref, {FilterCategory? existing}) {
    final name = TextEditingController(text: existing?.name);
    final optionsText = TextEditingController(text: existing?.options.join(', '));
    showDialog(context: context, builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.navySurface,
      title: Text(existing == null ? 'إضافة فلتر' : 'تعديل فلتر', style: AppTextStyles.headlineAr.copyWith(fontSize: 18)),
      content: SizedBox(width: 400, child: Column(mainAxisSize: MainAxisSize.min, children: [
        AdminTextField(label: 'اسم الفلتر', controller: name),
        const SizedBox(height: 12),
        AdminTextField(label: 'الخيارات (مفصولة بفاصلة)', controller: optionsText),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
        AppButton.primary(label: 'حفظ', onPressed: () {
          final category = FilterCategory(
            id: existing?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
            name: name.text.trim(),
            options: optionsText.text.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList(),
          );
          existing == null ? ref.read(filterCategoriesControllerProvider.notifier).add(category) : ref.read(filterCategoriesControllerProvider.notifier).update(category);
          Navigator.pop(ctx);
        }),
      ],
    ));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(filterCategoriesControllerProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      AppButton.primary(label: '+ إضافة فلتر', onPressed: () => _openForm(context, ref)),
      const SizedBox(height: 20),
      Expanded(child: ListView(children: [
        for (final c in categories)
          Container(
            margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: AppColors.navySurface, border: Border.all(color: AppColors.border)),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(c.name, style: AppTextStyles.bodyAr.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.bold)),
                Text(c.options.join(' · '), style: AppTextStyles.bodyAr.copyWith(fontSize: 12, color: AppColors.textSecondary)),
              ])),
              IconButton(icon: const Icon(Icons.edit, color: AppColors.gold, size: 20), onPressed: () => _openForm(context, ref, existing: c)),
              IconButton(icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20), onPressed: () => ref.read(filterCategoriesControllerProvider.notifier).remove(c.id)),
            ]),
          ),
      ])),
    ]);
  }
}