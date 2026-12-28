import 'ingredient.dart';
class Recipe {
  String name;
  String img;
  String instructions;
  List<Ingredient> ingredients;
  String? link;

  Recipe ({required this.name, required this.img, required this.instructions, required this.ingredients, this.link});
}