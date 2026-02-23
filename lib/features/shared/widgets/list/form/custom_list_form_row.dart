import 'package:flutter/material.dart';

import 'list_form.dart';

class CustomListFormRow extends StatelessWidget {
  /// [CustomListTextFormField] children.
  final List<CustomListTextFormField> children;

  const CustomListFormRow({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    final List<Widget> processedChildren = processChildren();

    return Row(spacing: 4, children: processedChildren);
  }

  List<Widget> processChildren() {
    final List<Expanded> newChildren = [];

    for (int index = 0; index < children.length; index++) {
      // Find item
      CustomListTextFormField item = children[index];

      // Set default item border radius.
      BorderRadius itemBorderRadius = BorderRadius.circular(5);

      // Set external border radius (for first and last items).
      final Radius itemExternalBorderRadius = Radius.circular(15);

      // Set external border for first item.
      if (index == 0) {
        itemBorderRadius = itemBorderRadius.copyWith(
          topLeft: itemExternalBorderRadius,
          bottomLeft: itemExternalBorderRadius,
        );
      }

      // Set external border for last item.
      if (index == children.length - 1) {
        itemBorderRadius = itemBorderRadius.copyWith(
          topRight: itemExternalBorderRadius,
          bottomRight: itemExternalBorderRadius,
        );
      }

      // Set item border radius
      item = item.copyWith(borderRadius: itemBorderRadius);

      newChildren.add(Expanded(child: item));
    }

    return newChildren;
  }
}
