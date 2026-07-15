import 'package:flutter/material.dart';
import 'package:smart_fruitveg_nutrition_guide/models/food_item.dart';
import 'package:smart_fruitveg_nutrition_guide/services/api_service.dart';
import 'package:smart_fruitveg_nutrition_guide/widgets/food_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<FoodItem> foods = [];
  bool loading = true;
  String query = '';

  @override
  void initState() {
    super.initState();
    _loadFoods();
  }

  Future<void> _loadFoods() async {
    try {
      final data = await ApiService.fetchFoods();
      setState(() {
        foods = data.map((item) => FoodItem.fromJson(item)).toList();
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
    }
  }

  Future<void> _searchFoods(String value) async {
    if (value.trim().isEmpty) {
      _loadFoods();
      return;
    }
    try {
      final data = await ApiService.searchFoods(value);
      setState(() => foods = data.map((item) => FoodItem.fromJson(item)).toList());
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart FruitVeg Nutrition Guide'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Center(child: Icon(Icons.eco)),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search fruits, vegetables, vitamins...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() => query = value);
                  _searchFoods(value);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Wrap(
                spacing: 8,
                children: [
                  _chip('Fruits'),
                  _chip('Vegetables'),
                  _chip('Seasonal'),
                  _chip('Vitamins'),
                  _chip('Minerals'),
                ],
              ),
            ),
            Expanded(
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                      ),
                      itemCount: foods.length,
                      itemBuilder: (context, index) {
                        return FoodCard(food: foods[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }

  Widget _chip(String label) {
    return ActionChip(
      label: Text(label),
      onPressed: () {},
    );
  }
}
