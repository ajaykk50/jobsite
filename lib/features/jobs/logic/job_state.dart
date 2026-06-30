import 'package:equatable/equatable.dart';
import '../data/models/job_model.dart';

abstract class JobState extends Equatable {
  const JobState();

  @override
  List<Object?> get props => [];
}

class JobLoading extends JobState {
  final List<JobModel> previousJobs;

  const JobLoading([this.previousJobs = const []]);

  @override
  List<Object?> get props => [previousJobs];
}

class JobLoaded extends JobState {
  final List<JobModel> jobs;

  const JobLoaded(this.jobs);

  @override
  List<Object?> get props => [jobs];
}

class JobError extends JobState {
  final String message;

  const JobError(this.message);

  @override
  List<Object?> get props => [message];
}
