import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';
import '../services/themealdb.dart';
import '../widgets/recipe_card.dart';
import '../widgets/search.dart';
import 'recipe_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String category;
  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final TheMealDB service = TheMealDB();
  late Future<List<Meal>> meals;

  @override
  void initState() {
    super.initState();
    meals = service.getMealsByCategory(widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category)),
      body: Column(children: [
        Search(hint: 'Search meals',
        onChanged: (value) {
          setState(() {
          if (value.isEmpty) {
            meals = service.getMealsByCategory(widget.category);
          } else {
            meals = service.searchMeals(widget.category, value);
          }
        });
  }, 
  ),
  Expanded(child: FutureBuilder<List<Meal>>(
    future: meals,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return Center(child: Text('Error: ${snapshot.error}'));
}
      if (!snapshot.hasData) {
        return const Center(child: CircularProgressIndicator()); 
      }
      final list = snapshot.data!;
      return GridView.count(crossAxisCount: 2,
      children: [
        for (var meal in list)
        RecipeCard(meal: meal,
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => RecipeScreen(recipe: service.getRecipe(meal.id)),
          ));
    },
    ),
      ],
      );
    },
  ),
  ),
      ],
      ),
    );
  }
}
  