import 'package:flutter/material.dart';
import '../components/product_form.dart';

/// Edit a product. The list and the index are given so saving changes the
/// item that is already in the Manage Products list.
class EditProductPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;
  final int index;

  const EditProductPage({super.key, this.items, this.index = 0});

  @override
  Widget build(BuildContext context) {
    return ProductForm(isEditing: true, items: items, editIndex: index);
  }
}























// Scaffold
// ├── AppBar
// │   └── Text ('Add Product' / 'Edit Product')
// └── body: SafeArea
//     └── SingleChildScrollView
//         └── Form
//             └── Column
//                 ├── Text ('PRODUCT IMAGE' / 'PRODUCT MEDIA')
//                 ├── SizedBox
//                 ├── Container (Photo Card)
//                 │   └── Column
//                 │       ├── ClipRRect -> Image.asset (Edit mode)
//                 │       │   OR Icon (add_a_photo) (Add mode)
//                 │       ├── SizedBox
//                 │       ├── Text ('Upload Product Image')
//                 │       ├── SizedBox
//                 │       └── TextButton ('Choose File' / 'Change Image')
//                 ├── SizedBox
//                 ├── TextFormField (Product Name)
//                 ├── SizedBox
//                 ├── DropdownButtonFormField (Brand)
//                 │   └── DropdownMenuItem (Options)
//                 ├── SizedBox
//                 ├── DropdownButtonFormField (Category)
//                 │   └── DropdownMenuItem (Options)
//                 ├── SizedBox
//                 ├── DropdownButtonFormField (Thickness)
//                 │   └── DropdownMenuItem (Options)
//                 ├── SizedBox
//                 ├── DropdownButtonFormField (Sheet Size)
//                 │   └── DropdownMenuItem (Options)
//                 ├── SizedBox
//                 ├── TextFormField (Price)
//                 ├── SizedBox
//                 ├── TextFormField (Description)
//                 ├── SizedBox
//                 └── Row
//                     ├── Expanded
//                     │   └── ElevatedButton ('Register' / 'Update')
//                     └── Expanded
//                         └── OutlinedButton ('Clear' / 'Cancel')