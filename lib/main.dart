import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:firebase_core/firebase_core.dart';
import 'core/di/injection.dart';
import 'core/router/router.dart';
import 'features/jobs/logic/job_cubit.dart';
import 'features/jobs/logic/category/category_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Removes '#' from the Web URL path (e.g. /jobs/Technology instead of /#/jobs/Technology)
  usePathUrlStrategy();

  // Set up dependency injection locator
  setupDependencyInjection();

  // Initialize Firebase with placeholders.
  // Replace these credentials with your web keys from the Firebase Console.
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyAkQp6nlxfPPtHRVl09KdA6cR5b_XC8-x4",
          authDomain: "jobs-cc3ca.firebaseapp.com",
          projectId: "jobs-cc3ca",
          storageBucket: "jobs-cc3ca.firebasestorage.app",
          messagingSenderId: "933761145340",
          appId: "1:933761145340:web:af63f4c3b1131879f03a79",
          measurementId: "G-FMM6N9WD1J",
      ),
    );
  } catch (e) {
    debugPrint("Firebase initialization info: $e");
    debugPrint("Please ensure you replace placeholder options with your real Firebase web configuration.");
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<JobCubit>(
          create: (_) => getIt<JobCubit>(),
        ),
        BlocProvider<CategoryCubit>(
          create: (_) => getIt<CategoryCubit>()..loadCategories(),
        ),
      ],
      child: MaterialApp.router(
        title: 'CareersHub - Public Job Portal',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB), // Sleek royal blue
            brightness: Brightness.light,
          ),
          fontFamily: 'Inter',
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2563EB),
            brightness: Brightness.dark,
          ),
          fontFamily: 'Inter',
        ),
        routerConfig: router,
      ),
    );
  }
}
