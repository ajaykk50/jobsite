import 'package:cloud_firestore/cloud_firestore.dart';

class CategoryModel {
  final String id;
  final String name;
  final List<String> subcategories;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.subcategories,
  });

  factory CategoryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    
    final rawSubcategories = data['subcategories'];
    List<String> parsedSubcategories = [];
    if (rawSubcategories is List) {
      parsedSubcategories = rawSubcategories.map((e) => e.toString()).toList();
    }

    return CategoryModel(
      id: doc.id,
      name: data['name'] as String? ?? '',
      subcategories: parsedSubcategories,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'subcategories': subcategories,
    };
  }
}
