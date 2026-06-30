import 'package:cloud_firestore/cloud_firestore.dart';

class JobModel {
  final String id;
  final String title;
  final String company;
  final String description;
  final String category;
  final String subcategory;
  final String salaryRange;
  final DateTime timestamp;
  final bool isFeatured;
  final String applicationUrl;

  const JobModel({
    required this.id,
    required this.title,
    required this.company,
    required this.description,
    required this.category,
    required this.subcategory,
    required this.salaryRange,
    required this.timestamp,
    required this.isFeatured,
    required this.applicationUrl,
  });

  factory JobModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    
    DateTime parsedTime;
    final dynamic ts = data['timestamp'];
    if (ts is Timestamp) {
      parsedTime = ts.toDate();
    } else if (ts is String) {
      parsedTime = DateTime.tryParse(ts) ?? DateTime.now();
    } else {
      parsedTime = DateTime.now();
    }

    return JobModel(
      id: doc.id,
      title: data['title'] as String? ?? '',
      company: data['company'] as String? ?? '',
      description: data['description'] as String? ?? '',
      category: data['category'] as String? ?? '',
      subcategory: data['subcategory'] as String? ?? '',
      salaryRange: data['salaryRange'] as String? ?? '',
      timestamp: parsedTime,
      isFeatured: data['isFeatured'] as bool? ?? false,
      applicationUrl: data['applicationUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'company': company,
      'description': description,
      'category': category,
      'subcategory': subcategory,
      'salaryRange': salaryRange,
      'timestamp': Timestamp.fromDate(timestamp),
      'isFeatured': isFeatured,
      'applicationUrl': applicationUrl,
    };
  }

  JobModel copyWith({
    String? id,
    String? title,
    String? company,
    String? description,
    String? category,
    String? subcategory,
    String? salaryRange,
    DateTime? timestamp,
    bool? isFeatured,
    String? applicationUrl,
  }) {
    return JobModel(
      id: id ?? this.id,
      title: title ?? this.title,
      company: company ?? this.company,
      description: description ?? this.description,
      category: category ?? this.category,
      subcategory: subcategory ?? this.subcategory,
      salaryRange: salaryRange ?? this.salaryRange,
      timestamp: timestamp ?? this.timestamp,
      isFeatured: isFeatured ?? this.isFeatured,
      applicationUrl: applicationUrl ?? this.applicationUrl,
    );
  }
}
