import 'package:flutter/material.dart';
import '../components/product_form.dart';

// Add a product. The list is given so the new product is added to it.
class AddProductPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;

  const AddProductPage({super.key, this.items});

  @override
  Widget build(BuildContext context) {
    return ProductForm(items: items);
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