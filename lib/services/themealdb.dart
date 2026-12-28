import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe.dart';
import '../models/ingredient.dart';
import '../models/category.dart';
import '../models/meal.dart';

class TheMealDB{

  List<Ingredient> getIngredients (Map<String,dynamic> meal){
    List<Ingredient> ingr = [];
    for(int i=1; i<=20; i++)
    {
      String ingredient = meal['strIngredient$i'] ?? '';
      String measurement = meal['strMeasure$i'] ?? '';
      if(ingredient.trim().isNotEmpty) {
        ingr.add(Ingredient(ingredient: ingredient, measurement: measurement.isNotEmpty ? measurement : null),);
      }
    }
    return ingr;
  }

  Future<Recipe> getRandomRecipe () async { 
    final response = await http.get (
      Uri.parse('https://www.themealdb.com/api/json/v1/1/random.php'),
    );
    if(response.statusCode == 200) {
      final data0 = json.decode(response.body);
      final data = data0['meals'][0];
    
      return Recipe(img: data['strMealThumb'], name: data['strMeal'], instructions: data['strInstructions'], ingredients: getIngredients(data), link: data['strYoutube']?.isNotEmpty == true ? data['strYoutube'] : null);
  }
  throw Exception('Could not fetch recipe. Status code ${response.statusCode}');
  }

  Future<List<Category>> getCategories () async {
    final response = await http.get (
      Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'),
    );
    if(response.statusCode == 200)
    {
    List<Category> categories = [];
    final data0 = json.decode(response.body);
    final data = data0['categories'];
    for(int i=0; i<data.length; i++) {
      categories.add(Category(img: data[i]['strCategoryThumb'], name: data[i]['strCategory'], description: data[i]['strCategoryDescription']),);
    }
    return categories;
  }
  throw Exception('Could not fetch categories. Status code ${response.statusCode}');
  }

  Future<Recipe> getRecipe (String id) async { 
    final response = await http.get (
      Uri.parse('https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id'), 
    );
    if(response.statusCode == 200) {
      final data0 = json.decode(response.body);
      final data = data0['meals'][0];
    
      return Recipe(img: data['strMealThumb'], name: data['strMeal'], instructions: data['strInstructions'], ingredients: getIngredients(data), link: data['strYoutube']?.isNotEmpty == true ? data['strYoutube'] : null);
  }
  throw Exception('Could not fetch recipe. Status code ${response.statusCode}');
  }

  Future<List<Meal>> getMealsByCategory (String category) async {
    final response = await http.get (
      Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'),
    );
    if(response.statusCode == 200)
    {
    List<Meal> meals = [];
    final data0 = json.decode(response.body);
    final data = data0['meals'];
    if(data==null) return [];
    for(int i=0; i<data.length; i++) {
      meals.add(Meal(img: data[i]['strMealThumb'], name: data[i]['strMeal'], id: data[i]['idMeal']),);
    }
    return meals;
  }
  throw Exception('Could not fetch meals. Status code ${response.statusCode}');
  }

  Future<List<Meal>> searchMeals (String category, String query) async {
    final response = await http.get (
      Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query'),
    );
    if(response.statusCode == 200)
    {
    List<Meal> meals = [];
    final data0 = json.decode(response.body);
    final data = data0['meals'];
    if(data==null) return [];
    for(int i=0; i<data.length; i++) {
      if(data[i]['strCategory'].toLowerCase()==category.toLowerCase()) {
      meals.add(Meal(img: data[i]['strMealThumb'], name: data[i]['strMeal'], id: data[i]['idMeal']),);
      }
    }
    return meals;
  }
  throw Exception('Could not fetch meals. Status code ${response.statusCode}');
  }

}

