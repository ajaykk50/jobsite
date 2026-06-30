import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/job_model.dart';
import '../models/category_model.dart';

abstract class JobRepository {
  Stream<List<JobModel>> getJobsStream({String? category, String? subcategory});
  Stream<List<CategoryModel>> getCategoriesStream();
}

class FirestoreJobRepository implements JobRepository {
  final FirebaseFirestore firestore;

  FirestoreJobRepository({required this.firestore});

  @override
  Stream<List<JobModel>> getJobsStream({String? category, String? subcategory}) {
    Query query = firestore.collection('jobs');

    if (category != null && category.trim().isNotEmpty) {
      query = query.where('category', isEqualTo: category.trim());
    }

    if (subcategory != null && subcategory.trim().isNotEmpty) {
      query = query.where('subcategory', isEqualTo: subcategory.trim());
    }

    // Retrieve snapshots and sort client-side in Dart to avoid requiring a composite index.
    return query.snapshots().map((snapshot) {
      final jobs = snapshot.docs.map((doc) => JobModel.fromFirestore(doc)).toList();
      jobs.sort((a, b) => b.timestamp.compareTo(a.timestamp));
      return jobs;
    });
  }

  @override
  Stream<List<CategoryModel>> getCategoriesStream() {
    // Queries the dynamic categories collection
    return firestore
        .collection('categories')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => CategoryModel.fromFirestore(doc))
          .toList();
    });
  }
}
