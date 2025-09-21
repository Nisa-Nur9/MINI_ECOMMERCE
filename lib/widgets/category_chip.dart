import 'package:flutter/material.dart';
import '../models/category_model.dart';

class CategoryChip extends StatelessWidget {
  final Category? category;
  final bool isSelected;
  final VoidCallback onTap;
  final String? customLabel;

  const CategoryChip({
    Key? key,
    this.category,
    required this.isSelected,
    required this.onTap,
    this.customLabel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(customLabel ?? category?.name ?? 'Kategori'),
        selected: isSelected,
        onSelected: (_) => onTap(),
        selectedColor: Theme.of(context).primaryColor.withOpacity(0.2),
        checkmarkColor: Theme.of(context).primaryColor,
        backgroundColor: Colors.grey.shade200,
        labelStyle: TextStyle(
          color: isSelected 
              ? Theme.of(context).primaryColor 
              : Colors.grey.shade700,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
        side: BorderSide(
          color: isSelected 
              ? Theme.of(context).primaryColor 
              : Colors.transparent,
          width: 1,
        ),
        elevation: isSelected ? 2 : 0,
      ),
    );
  }
}

// Kategori chip listesi için wrapper widget
class CategoryChipList extends StatelessWidget {
  final List<Category> categories;
  final Category? selectedCategory;
  final Function(Category?) onCategorySelected;

  const CategoryChipList({
    Key? key,
    required this.categories,
    required this.selectedCategory,
    required this.onCategorySelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          // "Tümü" chip'i
          CategoryChip(
            customLabel: 'Tümü',
            isSelected: selectedCategory == null,
            onTap: () => onCategorySelected(null),
          ),
          // Kategori chip'leri
          ...categories.map(
            (category) => CategoryChip(
              category: category,
              isSelected: selectedCategory?.id == category.id,
              onTap: () => onCategorySelected(category),
            ),
          ),
        ],
      ),
    );
  }
}