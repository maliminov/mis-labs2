import 'package:material_ui/material_ui.dart';
import '../models/meal.dart';

class RecipeCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback onTap;

  const RecipeCard({super.key, required this.meal, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Column(children: [
          Expanded(child: Image.network(meal.img)), 
          Text(meal.name, maxLines:1, overflow:TextOverflow.ellipsis),
          ],
          ),
      ),
    );
  }
}