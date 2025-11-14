import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/meal_api_service.dart';
import '../models/cart_model.dart';

class MenuScreen extends StatefulWidget {
  final String category;

  const MenuScreen({super.key, required this.category});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen>
    with SingleTickerProviderStateMixin {
  final MealApiService _apiService = MealApiService();
  late Future<List<Map<String, dynamic>>> _mealsFuture;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  static const Map<String, String> fallbackImages = {
    'dessert': 'assets/images/dessertimage.jpeg',
    'seafood': 'assets/images/seafoodimage.jpeg',
    'pasta': 'assets/images/pastaimage.jpg',
    'chicken': 'assets/images/chickenimage.jpg',
    'beef': 'assets/images/beefimage.jpeg',
    'miscellaneous': 'assets/images/miscellaneousimage.jpeg',
    'lamb': 'assets/images/lambimage.webp',
  };

  @override
  void initState() {
    super.initState();
    _mealsFuture = _apiService.fetchMealsByCategory(widget.category);

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  String getFallbackImage(String category) {
    return fallbackImages[category.toLowerCase()] ??
        'assets/images/placeholder.png';
  }

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _mealsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(
                color: Theme.of(context).primaryColor,
              ),
            );
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No meals found."));
          }

          final meals = snapshot.data!;
          _fadeController.forward(); // trigger animation once meals load

          return FadeTransition(
            opacity: _fadeAnimation,
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                final imageUrl = meal['strMealThumb'];
                final displayImage = (imageUrl != null && imageUrl.isNotEmpty)
                    ? imageUrl
                    : getFallbackImage(widget.category);
                final mealName = meal['strMeal'] ?? 'Unnamed Meal';

                return Card(
                  color: Theme.of(context).cardTheme.color,
                  shape: Theme.of(context).cardTheme.shape,
                  elevation: Theme.of(context).cardTheme.elevation ?? 3,
                  clipBehavior: Theme.of(context).cardTheme.clipBehavior ??
                      Clip.antiAlias,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: displayImage.startsWith('http')
                            ? Image.network(
                          displayImage,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Image.asset(
                            getFallbackImage(widget.category),
                            fit: BoxFit.cover,
                          ),
                        )
                            : Image.asset(
                          displayImage,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: Text(
                          mealName,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        color: Theme.of(context).iconTheme.color,
                        onPressed: () {
                          cart.addItem(
                            id: meal['idMeal'] ?? DateTime.now().toString(),
                            name: mealName,
                            price: 5.0,
                            imageUrl: displayImage,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text("Added to cart!"),
                              backgroundColor:
                              Theme.of(context).colorScheme.primary,
                              duration: const Duration(seconds: 1),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
