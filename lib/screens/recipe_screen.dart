import 'package:material_ui/material_ui.dart';
import '../models/recipe.dart';

class RecipeScreen extends StatelessWidget {
  final Future<Recipe> recipe;
  const RecipeScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(title: const Text('Recipe')),
      body: FutureBuilder(future: recipe, builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'),);
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = snapshot.data!;

        return ListView(
          padding: const EdgeInsets.all(10),
          children: [
            Image.network(data.img),
            Text(data.name, style: const TextStyle(fontSize: 20)),
            const SizedBox(height:  10),
            const Text('Ingredients', style: TextStyle(fontSize: 16)),
            for(var item in data.ingredients)
            Text('${item.ingredient} ${item.measurement ?? ''}'),
            const SizedBox(height: 10),
            const Text('Instructions', style: TextStyle(fontSize: 16)),
            Text(data.instructions),
            const SizedBox(height: 10),
            if (data.link != null) SelectableText('YouTube: ${data.link}'),
          ],
        );
      },
      ),
    );
  }
}