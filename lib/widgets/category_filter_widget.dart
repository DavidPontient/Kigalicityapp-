import 'package:flutter/material.dart';

//i think i coudl have compiled these widgets to the search bar but decided to just make two
class CategoryFilter extends StatelessWidget {
  final ValueChanged<String> onSelected;
  const CategoryFilter({super.key, required this.onSelected});

  final List<String> categories = const [
    "All",
    "Restaurant",
    "Hotel",
    "Shop",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ChoiceChip(
              label: Text(categories[index]),
              selected: false,
              onSelected: (_) => onSelected(categories[index]),
            ),
          );
        },
      ),
    );
  }
}
