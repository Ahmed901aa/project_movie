import 'package:flutter/material.dart';

class FilterChipsBar extends StatelessWidget {
  final String selectedFilter;
  final List<String> filters;
  final ValueChanged<String> onFilterSelected;

  const FilterChipsBar({
    super.key,
    required this.selectedFilter,
    required this.filters,
    required this.onFilterSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selectedFilter == filter;
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                filter,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.grey[400],
                  fontSize: 12,
                ),
              ),
              selected: isSelected,
              onSelected: (selected) => onFilterSelected(filter),
              backgroundColor: Colors.grey[800],
              selectedColor: Colors.deepPurple,
              checkmarkColor: Colors.white,
            ),
          );
        },
      ),
    );
  }
}
