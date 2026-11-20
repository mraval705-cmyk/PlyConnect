import 'package:flutter/material.dart';
import '../components/brand_form.dart';

/// Edit a brand. The list and the index of the item are given, so saving
/// changes the item that is already in the Manage Brands list.
class EditBrandPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;
  final int index;

  const EditBrandPage({super.key, this.items, this.index = 0});

  @override
  Widget build(BuildContext context) {
    return BrandForm(isEditing: true, items: items, editIndex: index);
  }
}

























// Scaffold
// ├── AppBar
// │   └── Text ('Add Brand' / 'Edit Brand')
// └── body: SafeArea
//     └── SingleChildScrollView
//         └── Form
//             └── Column
//                 ├── Text ('BRAND LOGO' / 'BRAND MEDIA')
//                 ├── SizedBox
//                 ├── Container (Logo Card)
//                 │   └── Column
//                 │       ├── ClipRRect -> Image.asset (Edit mode)
//                 │       │   OR Icon (add_a_photo) (Add mode)
//                 │       ├── SizedBox
//                 │       ├── Text ('Upload Brand Logo')
//                 │       ├── SizedBox
//                 │       └── TextButton ('Choose File' / 'Change Image')
//                 ├── SizedBox
//                 ├── Text ('BRAND NAME')
//                 ├── SizedBox
//                 ├── TextFormField (Brand Name)
//                 ├── SizedBox
//                 ├── Text ('SHORT DESCRIPTION')
//                 ├── SizedBox
//                 ├── TextFormField (Description)
//                 ├── SizedBox
//                 └── ElevatedButton ('Save Brand' / 'Update Brand')