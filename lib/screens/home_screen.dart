import 'package:material_ui/material_ui.dart';
import '../services/themealdb.dart';
import '../models/category.dart';
import '../widgets/category_card.dart';
import '../widgets/search.dart';
import 'category_screen.dart';
import 'recipe_screen.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TheMealDB service = TheMealDB();
  late Future<List<Category>> categories;
  String query = '';
  
  @override
  void initState() {
    super.initState();
    categories = service.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe categories'),
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        actions: [
          TextButton.icon(
          icon: const Icon(Icons.casino),
          label: const Text('Random recipe'),
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(
              builder: (context) => RecipeScreen(recipe: service.getRandomRecipe()),
            ));
          },
          ),
        ],
      ),
      body: Column(
        children: [
          Search(
            hint: 'Search categories',
            onChanged: (value) {
              setState(() {
                query = value.toLowerCase();
              });
            },
            ),
            Expanded(
              child: FutureBuilder<List<Category>>(
        future: categories,
        builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final categoryList = snapshot.data!
          .where((c) => c.name.toLowerCase().contains(query)).toList();

        return ListView.builder(itemCount: categoryList.length, itemBuilder: (context, index) {
          return CategoryCard(
            category: categoryList[index],
            onTap: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => CategoryScreen(category: categoryList[index].name),
              ));
            },
          );
          },
          );
        },
       ),
       ),
      ],
      ),
    );
  }
}
