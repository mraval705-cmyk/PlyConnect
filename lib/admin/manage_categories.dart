import 'package:flutter/material.dart';
import '../resources/color_resources.dart';
import '../resources/sample_data.dart';
import '../services/category_service.dart';
import 'add_category.dart';
import 'edit_category.dart';

class ManageCategoriesPage extends StatefulWidget {
  const ManageCategoriesPage({super.key});

  @override
  State<ManageCategoriesPage> createState() => _ManageCategoriesPageState();
}

class _ManageCategoriesPageState extends State<ManageCategoriesPage> {
  String search = '';

  final List<Map<String, dynamic>> categories = List<Map<String, dynamic>>.from(
    SampleData.categories,
  );

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    try {
      final list = await CategoryService.getCategories();
      if (list.isNotEmpty && mounted) {
        setState(() {
          categories.clear();
          categories.addAll(list);
        });
      }
    } catch (e) {
      debugPrint('Load categories error: $e');
    }
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// Opens a confirmation dialog before anything is deleted.
  void askBeforeDelete(String title, VoidCallback onYes) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(title),
          content: const Text('This action cannot be undone.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onYes();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: ColorResources.primary,
                foregroundColor: ColorResources.white,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void removeItem(String id) {
    askBeforeDelete('Delete this category?', () {
      setState(() {
        categories.removeWhere((item) => item['id'] == id);
      });

      CategoryService.deleteCategory(id).catchError((e) {
        debugPrint('Firestore delete category error: $e');
      });
      SampleData.categories.removeWhere((item) => item['id'] == id);

      showMessage('Category removed.');
    });
  }

  Widget categoryCard(Map<String, dynamic> category) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ColorResources.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorResources.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${category['name']}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ColorResources.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${category['description']}',
                  style: const TextStyle(
                    height: 1.4,
                    color: ColorResources.text,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Edit category',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EditCategoryPage(
                    items: categories,
                    index: categories.indexOf(category),
                  ),
                ),
              ).then((changed) async {
                if (changed == true) {
                  await _loadCategories();
                }
              });
            },
            icon: const Icon(
              Icons.edit_outlined,
              color: ColorResources.primary,
            ),
          ),

          IconButton(
            tooltip: 'Remove category',
            onPressed: () => removeItem('${category['id']}'),
            icon: const Icon(
              Icons.delete_outline,
              color: ColorResources.primary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = categories.where((category) {
      final name = '${category['name']}'.toLowerCase();
      final description = '${category['description']}'.toLowerCase();
      return name.contains(search) || description.contains(search);
    }).toList();

    return Scaffold(
      backgroundColor: ColorResources.background,
      appBar: AppBar(
        title: const Text('Categories'),
        backgroundColor: ColorResources.background,
        foregroundColor: ColorResources.primary,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search Category',
                      prefixIcon: Icon(
                        Icons.search,
                        color: ColorResources.primary,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        search = value.trim().toLowerCase();
                      });
                    },
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AddCategoryPage(items: categories),
                          ),
                        ).then((changed) async {
                          if (changed == true) {
                            await _loadCategories();
                          }
                        });
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Category'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: visible.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'No category found.',
                            style: TextStyle(color: ColorResources.text),
                          ),
                          if (search.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            OutlinedButton.icon(
                              onPressed: () {
                                setState(() {
                                  search = '';
                                });
                              },
                              icon: const Icon(Icons.refresh),
                              label: const Text('Clear search'),
                            ),
                          ],
                        ],
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.all(16),
                      children: visible.map(categoryCard).toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

// Scaffold
// ├── AppBar
// │   └── Text ('Categories')
// └── body: SafeArea
//     └── Column
//         ├── Padding
//         │   └── Column
//         │       ├── TextField (Search bar)
//         │       │   └── prefixIcon: Icon (search)
//         │       ├── SizedBox
//         │       └── ElevatedButton.icon
//         │           ├── Icon (add)
//         │           └── Text ('Add Category')
//         ├── SizedBox
//         └── Expanded
//             └── ListView.builder
//                 └── Container (Category Card)
//                     └── Row
//                         ├── Expanded
//                         │   └── Column
//                         │       ├── Text (Category name)
//                         │       ├── SizedBox
//                         │       └── Text (Description)
//                         ├── IconButton
//                         │   └── Icon (edit)
//                         └── IconButton
//                             └── Icon (delete)
