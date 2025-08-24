import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/home.screen.dart';
import '../screens/persona_form.screen.dart';
import '../screens/persona_detail.screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/persona/new',
      name: 'new_persona',
      builder: (context, state) => const PersonaFormScreen(),
    ),
    GoRoute(
      path: '/persona/edit/:id',
      name: 'edit_persona',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return PersonaFormScreen(personaId: id);
      },
    ),
    GoRoute(
      path: '/persona/:id',
      name: 'persona_detail',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return PersonaDetailScreen(personaId: id);
      },
    ),
  ],
);
