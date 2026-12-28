import 'package:material_ui/material_ui.dart';
import '../models/category.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({super.key, required this.category, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(category.img, width: 70),
        title: Text(category.name),
        subtitle: Text(category.description ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
        onTap: onTap,
    ),
    );
  }
}