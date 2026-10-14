import 'package:flutter/material.dart';
import '../components/category_form.dart';

class EditCategoryPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;
  final int index;

  const EditCategoryPage({super.key, this.items, this.index = 0});

  @override
  Widget build(BuildContext context) {
    return CategoryForm(isEditing: true, items: items, editIndex: index);
  }
}
