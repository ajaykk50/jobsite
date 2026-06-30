import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/jobs/ui/screens/job_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const JobScreen();
      },
    ),
    GoRoute(
      path: '/jobs/:category',
      builder: (BuildContext context, GoRouterState state) {
        final category = state.pathParameters['category'];
        return JobScreen(initialCategory: category);
      },
      routes: [
        GoRoute(
          path: ':subcategory',
          builder: (BuildContext context, GoRouterState state) {
            final category = state.pathParameters['category'];
            final subcategory = state.pathParameters['subcategory'];
            return JobScreen(
              initialCategory: category,
              initialSubcategory: subcategory,
            );
          },
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: SelectableText(
        'Page not found: ${state.error}',
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    ),
  ),
);
