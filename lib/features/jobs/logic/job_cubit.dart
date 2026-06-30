import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/models/job_model.dart';
import '../data/repositories/job_repository.dart';
import 'job_state.dart';

class JobCubit extends Cubit<JobState> {
  final JobRepository _jobRepository;
  StreamSubscription? _jobsSubscription;

  JobCubit({required JobRepository jobRepository})
      : _jobRepository = jobRepository,
        super(const JobLoading());

  void loadJobs({String? category, String? subcategory}) {
    final previousJobs = state is JobLoaded
        ? (state as JobLoaded).jobs
        : (state is JobLoading ? (state as JobLoading).previousJobs : <JobModel>[]);
        
    emit(JobLoading(previousJobs));
    _jobsSubscription?.cancel();
    
    _jobsSubscription = _jobRepository
        .getJobsStream(category: category, subcategory: subcategory)
        .listen(
      (jobs) {
        debugPrint("--------------------------------------------------");
        debugPrint("🔥 FIRESTORE CALL RESULT: Loaded ${jobs.length} jobs successfully (Category: ${category ?? 'All'}, Subcategory: ${subcategory ?? 'All'}).");
        for (var job in jobs) {
          debugPrint("   ID: ${job.id} | ${job.title} at ${job.company} (Category: ${job.category}, Subcategory: ${job.subcategory}, Featured: ${job.isFeatured})");
          debugPrint("   URL: ${job.applicationUrl}");
        }
        debugPrint("--------------------------------------------------");
        emit(JobLoaded(jobs));
      },
      onError: (error) {
        debugPrint("❌ FIRESTORE QUERY ERROR: $error");
        emit(JobError(error.toString()));
      },
    );
  }

  @override
  Future<void> close() {
    _jobsSubscription?.cancel();
    return super.close();
  }
}
