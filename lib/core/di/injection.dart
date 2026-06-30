import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import '../../features/jobs/data/repositories/job_repository.dart';
import '../../features/jobs/logic/job_cubit.dart';
import '../../features/jobs/logic/category/category_cubit.dart';

final getIt = GetIt.instance;

void setupDependencyInjection() {
  // External
  getIt.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // Repositories
  getIt.registerLazySingleton<JobRepository>(
    () => FirestoreJobRepository(firestore: getIt<FirebaseFirestore>()),
  );

  // Logic / State Management
  getIt.registerFactory<JobCubit>(
    () => JobCubit(jobRepository: getIt<JobRepository>()),
  );
  
  getIt.registerFactory<CategoryCubit>(
    () => CategoryCubit(jobRepository: getIt<JobRepository>()),
  );
}
