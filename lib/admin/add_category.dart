import 'package:flutter/material.dart';
import '../components/category_form.dart';

class AddCategoryPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;

  const AddCategoryPage({super.key, this.items});

  @override
  Widget build(BuildContext context) {
    return CategoryForm(items: items);
  }
}
