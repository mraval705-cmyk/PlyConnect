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

























// Scaffold
// ├── AppBar
// │   └── Text ('Add Category' / 'Edit Category')
// └── body: SafeArea
//     └── SingleChildScrollView
//         └── Form
//             └── Column
//                 ├── Text ('CATEGORY IMAGE' / 'CATEGORY MEDIA')
//                 ├── SizedBox
//                 ├── Container (Photo Card)
//                 │   └── Column
//                 │       ├── ClipRRect -> Image.asset (Edit mode)
//                 │       │   OR Icon (add_a_photo) (Add mode)
//                 │       ├── SizedBox
//                 │       ├── Text ('Upload Category Image')
//                 │       ├── SizedBox
//                 │       └── TextButton ('Choose File' / 'Change Image')
//                 ├── SizedBox
//                 ├── Text ('CATEGORY NAME')
//                 ├── SizedBox
//                 ├── TextFormField (Category Name)
//                 ├── SizedBox
//                 ├── Text ('SHORT DESCRIPTION')
//                 ├── SizedBox
//                 ├── TextFormField (Description)
//                 ├── SizedBox
//                 └── ElevatedButton ('Save Category' / 'Update Category')