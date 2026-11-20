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