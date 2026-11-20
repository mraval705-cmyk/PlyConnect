import 'package:flutter/material.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/product_service.dart';

class ProductForm extends StatefulWidget {
  final bool isEditing;

  // The list that this form should add to or update. It is given by the
  // Manage Products screen so the change is visible in the list.
  final List<Map<String, dynamic>>? items;

  // The position of the item being edited inside that list.
  final int editIndex;

  const ProductForm({
    super.key,
    this.isEditing = false,
    this.items,
    this.editIndex = 0,
  });

  @override
  State<ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends State<ProductForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descriptionController = TextEditingController();

  String? brand;
  String? category;
  String? thickness;
  String? sheetSize;

  final brands = ['CenturyPly', 'Greenply', 'Kitply', 'Austin', 'Action Tesa'];

  final categories = [
    'MR Grade',
    'BWR Grade',
    'BWP Grade',
    'Commercial Plywood',
  ];

  final thicknesses = ['6 mm', '12 mm', '16 mm', '18 mm', '19 mm'];

  final sheetSizes = ['8 × 4 ft', '7 × 4 ft', '6 × 4 ft'];

  @override
  void initState() {
    super.initState();

    if (widget.isEditing) {
      if (widget.items != null &&
          widget.editIndex >= 0 &&
          widget.editIndex < widget.items!.length) {
        final item = widget.items![widget.editIndex];
        nameController.text = '${item['name'] ?? ''}';
        priceController.text = '${item['price'] ?? ''}';
        descriptionController.text = '${item['description'] ?? ''}';

        final itemBrand = '${item['brand'] ?? ''}';
        brand = brands.firstWhere(
          (b) => b.toLowerCase() == itemBrand.toLowerCase(),
          orElse: () => brands.first,
        );

        final itemCategory = '${item['category'] ?? ''}';
        category = categories.firstWhere(
          (c) => c.toLowerCase() == itemCategory.toLowerCase(),
          orElse: () => categories.first,
        );

        final itemThickness = '${item['thickness'] ?? ''}';
        thickness = thicknesses.firstWhere(
          (t) =>
              t.replaceAll(' ', '').toLowerCase() ==
              itemThickness.replaceAll(' ', '').toLowerCase(),
          orElse: () => thicknesses.first,
        );

        sheetSize = '${item['sheetSize'] ?? '8 × 4 ft'}';
        if (!sheetSizes.contains(sheetSize)) {
          sheetSize = sheetSizes.first;
        }
      } else {
        nameController.text = 'BWP Marine Plywood';
        priceController.text = '4640.00';
        descriptionController.text =
            'Premium boiling water proof marine grade plywood. '
            'Termite and borer resistant with superior strength '
            'for high-moisture areas.';

        brand = 'CenturyPly';
        category = 'BWP Grade';
        thickness = '19 mm';
        sheetSize = '8 × 4 ft';
      }
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration fieldDesign(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: ColorResources.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: ColorResources.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: ColorResources.primary),
      ),
    );
  }

  Widget dropdown(
    String label,
    String? selected,
    List<String> options,
    ValueChanged<String?> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: selected,
      isExpanded: true,
      decoration: fieldDesign(label),
      dropdownColor: ColorResources.white,
      items: options.map((option) {
        return DropdownMenuItem<String>(value: option, child: Text(option));
      }).toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return 'Please select $label';
        }
        return null;
      },
    );
  }

  bool isLoading = false;

  Future<void> saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final existingImage =
          (widget.isEditing &&
              widget.items != null &&
              widget.editIndex >= 0 &&
              widget.editIndex < widget.items!.length)
          ? '${widget.items![widget.editIndex]['image'] ?? 'assets/images/club_prime.png'}'
          : 'assets/images/club_prime.png';

      final existingId =
          (widget.isEditing &&
              widget.items != null &&
              widget.editIndex >= 0 &&
              widget.editIndex < widget.items!.length)
          ? '${widget.items![widget.editIndex]['id']}'
          : 'P${DateTime.now().millisecondsSinceEpoch}';

      final product = <String, dynamic>{
        'id': existingId,
        'name': nameController.text.trim(),
        'brand': brand ?? '',
        'category': category ?? '',
        'thickness': thickness ?? '',
        'sheetSize': sheetSize ?? '',
        'price': double.tryParse(priceController.text.trim()) ?? 0,
        'description': descriptionController.text.trim(),
        'image': existingImage,
      };

      if (widget.items != null) {
        if (widget.isEditing) {
          widget.items![widget.editIndex] = product;
        } else {
          widget.items!.add(product);
        }
      }

      // Dynamic Firebase Firestore sync
      if (widget.isEditing) {
        await ProductService.updateProduct(existingId, product).catchError((e) {
          debugPrint('Firestore update product error: $e');
        });
        final sampleIdx = SampleData.products.indexWhere((p) => p['id'] == existingId);
        if (sampleIdx != -1) {
          SampleData.products[sampleIdx] = product;
        }
      } else {
        await ProductService.addProduct(product).catchError((e) {
          debugPrint('Firestore add product error: $e');
          return existingId;
        });
        SampleData.products.add(product);
      }

      if (!mounted) {
        return;
      }

      showMessage(widget.isEditing ? 'Product updated.' : 'Product added.');

      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          Navigator.pop(context, true);
        }
      });
    } catch (error) {
      if (!mounted) return;
      showMessage('Could not save the product. $error');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.background,
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Product' : 'Add Product'),
        backgroundColor: ColorResources.background,
        foregroundColor: ColorResources.primary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.isEditing ? 'PRODUCT MEDIA' : 'PRODUCT IMAGE',
                  style: const TextStyle(fontSize: 12, color: ColorResources.text),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: ColorResources.white,
                    border: Border.all(color: ColorResources.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      if (widget.isEditing)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            (widget.items != null &&
                                    widget.editIndex >= 0 &&
                                    widget.editIndex < widget.items!.length)
                                ? '${widget.items![widget.editIndex]['image'] ?? 'assets/images/club_prime.png'}'
                                : 'assets/images/club_prime.png',
                            width: 120,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        const Icon(
                          Icons.add_a_photo_outlined,
                          size: 48,
                          color: ColorResources.lightText,
                        ),

                      const SizedBox(height: 12),

                      Text(
                        widget.isEditing
                            ? 'Current Image'
                            : 'Upload Product Image',
                        style: const TextStyle(color: ColorResources.text),
                      ),

                      const SizedBox(height: 8),

                      TextButton(
                        onPressed: () {
                          showMessage(
                            'Image selection ready.',
                          );
                        },
                        child: Text(
                          widget.isEditing ? 'Change Image' : 'Choose File',
                          style: const TextStyle(color: ColorResources.primary),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                TextFormField(
                  controller: nameController,
                  decoration: fieldDesign('Product Name'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter product name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                dropdown('Brand', brand, brands, (value) {
                  setState(() {
                    brand = value;
                  });
                }),

                const SizedBox(height: 20),

                dropdown('Category', category, categories, (value) {
                  setState(() {
                    category = value;
                  });
                }),

                const SizedBox(height: 20),

                dropdown('Thickness', thickness, thicknesses, (value) {
                  setState(() {
                    thickness = value;
                  });
                }),

                const SizedBox(height: 20),

                dropdown('Sheet Size', sheetSize, sheetSizes, (value) {
                  setState(() {
                    sheetSize = value;
                  });
                }),

                const SizedBox(height: 20),

                TextFormField(
                  controller: priceController,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: fieldDesign(
                    'Price per Sheet',
                  ).copyWith(prefixText: '₹ '),
                  validator: (value) {
                    final price = double.tryParse(value?.trim() ?? '');

                    if (price == null || !price.isFinite || price <= 0) {
                      return 'Enter a valid price greater than zero';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 20),

                TextFormField(
                  controller: descriptionController,
                  minLines: 3,
                  maxLines: 5,
                  decoration: fieldDesign('Product Description'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter product description';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 28),

                ElevatedButton(
                  onPressed: isLoading ? null : saveProduct,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorResources.button,
                    foregroundColor: ColorResources.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: isLoading
                      ? const SizedBox(
                          height: 22,
                          width: 22,
                          child: CircularProgressIndicator(
                            color: ColorResources.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          widget.isEditing ? 'Update Product' : 'Save Product',
                        ),
                ),

                const SizedBox(height: 12),

                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ColorResources.primary,
                    side: const BorderSide(color: ColorResources.primary),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('Cancel'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
