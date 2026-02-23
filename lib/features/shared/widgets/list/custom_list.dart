import 'package:flutter/material.dart';
import 'custom_list_item.dart';

class CustomList extends StatelessWidget {
  /// [CustomListItem] children list (form items are managed separetly).
  final List<CustomListItem> children;

  const CustomList({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    // Apply style for first and last items with a new children list.
    final List<CustomListItem> processedChildren = [];

    for (int index = 0; index < children.length; index++) {
      CustomListItem item = children[index];
      if (index == 0) item = item.copyWith(first: true);
      if (index == children.length - 1) item = item.copyWith(last: true);

      processedChildren.add(item);
    }

    return Column(spacing: 4, children: processedChildren);
  }
}
