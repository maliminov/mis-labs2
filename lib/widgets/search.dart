import 'package:material_ui/material_ui.dart';

class Search extends StatelessWidget {
  final String hint;
  final Function(String) onChanged;

  const Search({super.key, required this.hint, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: const EdgeInsets.all(10),
    child: TextField(
      decoration: InputDecoration(hintText:hint),
      onChanged: onChanged,
    ),
    );
  }
}