import 'package:flutter/material.dart';
import 'package:smart_fruitveg_nutrition_guide/models/food_item.dart';

class FoodDetailScreen extends StatelessWidget {
  final FoodItem food;

  const FoodDetailScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(food.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                food.image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Text(food.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(food.scientificName, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Text(food.description),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Nutrition Summary'),
            Wrap(spacing: 8, runSpacing: 8, children: [
              _statChip(context, 'Calories', '${food.calories.toStringAsFixed(0)} kcal'),
              _statChip(context, 'Protein', '${food.protein.toStringAsFixed(1)} g'),
              _statChip(context, 'Carbs', '${food.carbohydrates.toStringAsFixed(1)} g'),
              _statChip(context, 'Fiber', '${food.fiber.toStringAsFixed(1)} g'),
              _statChip(context, 'Water', '${food.waterContent.toStringAsFixed(0)}%'),
            ]),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Health Benefits'),
            ...food.healthBenefits.map((item) => ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.eco), title: Text(item))).toList(),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Vitamins'),
            ...food.vitamins.entries.map((entry) => ListTile(contentPadding: EdgeInsets.zero, title: Text(entry.key), trailing: Text(entry.value.toString()))).toList(),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Minerals'),
            ...food.minerals.entries.map((entry) => ListTile(contentPadding: EdgeInsets.zero, title: Text(entry.key), trailing: Text(entry.value.toString()))).toList(),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Preparation & Storage'),
            ...food.storageTips.map((item) => ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.storage), title: Text(item))).toList(),
            ...food.preparationTips.map((item) => ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.kitchen), title: Text(item))).toList(),
            const SizedBox(height: 16),
            _sectionTitle(context, 'Cautions'),
            ...food.cautions.map((item) => Text('• $item')).toList(),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
    );
  }

  Widget _statChip(BuildContext context, String label, String value) {
    return Chip(
      label: Column(
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall),
          Text(value, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
