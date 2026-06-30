import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/job_repository.dart';
import 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  final JobRepository _jobRepository;
  StreamSubscription? _categoriesSubscription;

  CategoryCubit({required JobRepository jobRepository})
      : _jobRepository = jobRepository,
        super(const CategoryLoading());

  void loadCategories() {
    emit(const CategoryLoading());
    _categoriesSubscription?.cancel();

    _categoriesSubscription = _jobRepository.getCategoriesStream().listen(
      (categories) {
        debugPrint("--------------------------------------------------");
        debugPrint("🔥 FIRESTORE CATEGORIES RESULT: Loaded ${categories.length} categories successfully.");
        for (var cat in categories) {
          debugPrint("   Category: ${cat.name} (Subcategories: ${cat.subcategories.join(', ')})");
        }
        debugPrint("--------------------------------------------------");
        emit(CategoryLoaded(categories));
      },
      onError: (error) {
        debugPrint("❌ FIRESTORE CATEGORIES QUERY ERROR: $error");
        emit(CategoryError(error.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _categoriesSubscription?.cancel();
    return super.close();
  }
}
