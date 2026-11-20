import 'package:flutter/material.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/category_service.dart';

class CategoryForm extends StatefulWidget {
  final bool isEditing;
  final List<Map<String, dynamic>>? items;
  final int editIndex;

  const CategoryForm({
    super.key,
    this.isEditing = false,
    this.items,
    this.editIndex = 0,
  });

  @override
  State<CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<CategoryForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.isEditing) {
      if (widget.items != null &&
          widget.editIndex >= 0 &&
          widget.editIndex < widget.items!.length) {
        final item = widget.items![widget.editIndex];
        nameController.text = '${item['name'] ?? ''}';
        descriptionController.text = '${item['description'] ?? ''}';
      } else {
        nameController.text = 'BWP Grade';
        descriptionController.text =
            'Boiling Water Proof marine grade plywood, '
            'ideal for high-moisture areas like kitchens '
            'and bathrooms.';
      }
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration fieldDesign(String hint) {
    return InputDecoration(
      hintText: hint,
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

  bool isLoading = false;

  Future<void> saveCategory() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final existingId =
          (widget.isEditing &&
              widget.items != null &&
              widget.editIndex >= 0 &&
              widget.editIndex < widget.items!.length)
          ? '${widget.items![widget.editIndex]['id']}'
          : 'C${DateTime.now().millisecondsSinceEpoch}';

      final existingImage =
          (widget.isEditing &&
              widget.items != null &&
              widget.editIndex >= 0 &&
              widget.editIndex < widget.items!.length)
          ? '${widget.items![widget.editIndex]['image'] ?? 'assets/images/commercial.png'}'
          : 'assets/images/commercial.png';

      final category = <String, dynamic>{
        'id': existingId,
        'name': nameController.text.trim(),
        'description': descriptionController.text.trim(),
        'image': existingImage,
      };

      if (widget.items != null) {
        if (widget.isEditing) {
          widget.items![widget.editIndex] = category;
        } else {
          widget.items!.add(category);
        }
      }

      // Live Firestore sync
      if (widget.isEditing) {
        await CategoryService.updateCategory(existingId, category).catchError((e) {
          debugPrint('Firestore update category error: $e');
        });
        final sIdx = SampleData.categories.indexWhere((c) => c['id'] == existingId);
        if (sIdx != -1) {
          SampleData.categories[sIdx] = category;
        }
      } else {
        await CategoryService.addCategory(category).catchError((e) {
          debugPrint('Firestore add category error: $e');
          return existingId;
        });
        SampleData.categories.add(category);
      }

      if (!mounted) {
        return;
      }

      showMessage(widget.isEditing ? 'Category updated.' : 'Category saved.');

      Future.delayed(const Duration(milliseconds: 400), () {
        if (mounted) {
          Navigator.pop(context, true);
        }
      });
    } catch (error) {
      if (!mounted) return;
      showMessage('Could not save the category. $error');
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
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.background,
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Category' : 'Add Category'),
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
                  widget.isEditing ? 'CATEGORY MEDIA' : 'CATEGORY IMAGE',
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
                                ? '${widget.items![widget.editIndex]['image'] ?? 'assets/images/commercial.png'}'
                                : 'assets/images/commercial.png',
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
                            : 'Upload Category Image',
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

                const Text(
                  'CATEGORY NAME',
                  style: TextStyle(fontSize: 12, color: ColorResources.text),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: fieldDesign('e.g., Marine Grade Plywood'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter category name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 24),

                const Text(
                  'SHORT DESCRIPTION',
                  style: TextStyle(fontSize: 12, color: ColorResources.text),
                ),

                const SizedBox(height: 8),

                TextFormField(
                  controller: descriptionController,
                  minLines: 3,
                  maxLines: 5,
                  decoration: fieldDesign(
                    'Describe this category and its uses...',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 32),

                ElevatedButton(
                  onPressed: isLoading ? null : saveCategory,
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
                          widget.isEditing
                              ? 'Update Category'
                              : 'Save Category',
                        ),
                ),

                const SizedBox(height: 12),

                OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: ColorResources.primary,
                    side: const BorderSide(color: ColorResources.border),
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
