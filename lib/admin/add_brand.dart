import 'package:flutter/material.dart';
import '../components/brand_form.dart';

// Add a brand. The list is given so the new brand can be added to it, which
// is why the change is visible on the Manage Brands screen.
class AddBrandPage extends StatelessWidget {
  final List<Map<String, dynamic>>? items;

  const AddBrandPage({super.key, this.items});

  @override
  Widget build(BuildContext context) {
    return BrandForm(items: items);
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