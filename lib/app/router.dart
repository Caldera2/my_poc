import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:my_poc/features/auth/presentation/login_screen.dart';
import 'package:my_poc/features/auth/presentation/signup_screen.dart';
import 'package:my_poc/features/auth/presentation/complete_profile_screen.dart';
import 'package:my_poc/features/auth/presentation/onboarding_screen.dart';
import 'package:my_poc/home/presentation/home_shell.dart';
import 'package:my_poc/screens/splash_screen.dart';
import 'package:my_poc/core/services/auth_service.dart';

// Auth state provider
final authStateProvider = StreamProvider((ref) {
  return AuthService.authStateChanges();
});

final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isOnboardingComplete = authState.value?.displayName != null; // example check

      final isAuthPath = state.uri.path.startsWith('/login') ||
          state.uri.path.startsWith('/signup') ||
          state.uri.path.startsWith('/onboarding') ||
          state.uri.path.startsWith('/complete-profile');

      if (!isLoggedIn && !isAuthPath && state.uri.path != '/splash') {
        return '/login';
      }

      if (isLoggedIn && !isOnboardingComplete && state.uri.path != '/complete-profile') {
        return '/complete-profile';
      }

      if (isLoggedIn && (state.uri.path == '/login' || state.uri.path == '/signup')) {
        return '/';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (_) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (_) => const SignupScreen()),
      GoRoute(path: '/onboarding', builder: (_) => const OnboardingScreen()),
      GoRoute(path: '/complete-profile', builder: (_) => const CompleteProfileScreen()),

      ShellRoute(
        builder: (context, state, child) => HomeShell(child: child),
        routes: [
          GoRoute(path: '/', builder: (_) => const FeedScreen()),
          GoRoute(path: '/forum', builder: (_) => const ForumScreen()),
          GoRoute(path: '/search', builder: (_) => const SearchScreen()),
          GoRoute(path: '/jobs', builder: (_) => const JobsScreen()),
          GoRoute(path: '/profile', builder: (_) => const ProfileScreen()),
          // Add nested routes for details
          GoRoute(path: '/post/:id', builder: (context, state) => PostDetailScreen(postId: state.pathParameters['id']!)),
          GoRoute(path: '/thread/:id', builder: (context, state) => ForumThreadDetailScreen(threadId: state.pathParameters['id']!)),
          GoRoute(path: '/job/:id', builder: (context, state) => JobDetailScreen(jobId: state.pathParameters['id']!)),
          GoRoute(path: '/event/:id', builder: (context, state) => EventDetailScreen(eventId: state.pathParameters['id']!)),
          GoRoute(path: '/chat', builder: (_) => const ChatListScreen()),
          GoRoute(path: '/chat/:uid', builder: (context, state) => ChatConversationScreen(peerId: state.pathParameters['uid']!)),
          GoRoute(path: '/notifications', builder: (_) => const NotificationsScreen()),
          GoRoute(path: '/settings', builder: (_) => const SettingsScreen()),
          GoRoute(path: '/edit-profile', builder: (_) => const EditProfileScreen()),
        ],
      ),
    ],
  );
});