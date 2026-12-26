import 'package:flutter/material.dart';

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/error_message.dart';
import '../widgets/meal_grid.dart';
import '../widgets/no_results.dart';
import '../widgets/search_field.dart';

class MealsPage extends StatefulWidget {
  final MealCategory category;

  const MealsPage({super.key, required this.category});

  @override
  State<MealsPage> createState() => _MealsPageState();
}

class _MealsPageState extends State<MealsPage> {
  List<Meal> _meals = [];
  List<Meal> _filteredMeals = [];
  bool _isLoading = true;
  bool _hasError = false;
  bool _isSearching = false;
  String _searchQuery = '';
  final ApiService _apiService = ApiService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.category.name),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorMessage(onRetry: _loadMeals);
    }
    return Column(
      children: [
        SearchField(
          hintText: 'Search ${widget.category.name} meals...',
          onChanged: _searchMeals,
        ),
        Expanded(child: _buildResults()),
      ],
    );
  }

  Widget _buildResults() {
    if (_filteredMeals.isNotEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: MealGrid(meals: _filteredMeals),
      );
    }
    if (_isSearching) {
      return const Center(child: CircularProgressIndicator());
    }
    return const NoResults(message: 'No meals found');
  }

  Future<void> _loadMeals() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final meals = await _apiService.loadMealsByCategory(widget.category.name);

      if (!mounted) return;
      setState(() {
        _meals = meals;
        _filteredMeals = meals;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  // search.php returns at most 25 meals from all categories, so on its own it
  // would miss some. We first show the matches from the list we already have,
  // then add the meals that the API finds for this category.
  Future<void> _searchMeals(String value) async {
    final query = value.trim();

    setState(() {
      _searchQuery = query;
      _isSearching = query.isNotEmpty;
      _filteredMeals = _meals
          .where((meal) => meal.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });

    if (query.isEmpty) return;

    List<Meal> foundMeals = [];
    try {
      foundMeals = await _apiService.searchMeals(
        query: query,
        category: widget.category.name,
      );
    } catch (e) {
      // The request failed: the matches from the loaded list stay on the screen
    }

    // Ignore an old answer if the user has typed something else meanwhile
    if (!mounted || query != _searchQuery) return;

    setState(() {
      _isSearching = false;
      for (var meal in foundMeals) {
        if (!_filteredMeals.any((shown) => shown.id == meal.id)) {
          _filteredMeals.add(meal);
        }
      }
    });
  }
}
