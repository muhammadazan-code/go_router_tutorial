import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/main.dart';
import 'package:go_router_tutorial/view/error_page.dart';
import 'package:go_router_tutorial/view/home_view.dart';
import 'package:go_router_tutorial/view/login_view.dart';
import 'package:go_router_tutorial/route/app_route_name.dart';
import 'package:go_router_tutorial/view/menu_screen.dart';

GoRouter appRouter = GoRouter(
  redirect: (context, state) {
    if (isLoggedIn) {
      return "/home";
    } else {
      return "/login";
    }
  },
  initialLocation: '/login',
  routes: <RouteBase>[
    GoRoute(
      path: '/login',
      name: AppRouteName.login,
      builder: (context, state) => const LoginScreen(),
      routes: [],
    ),
    GoRoute(
      path: '/home/:name',
      name: AppRouteName.home,
      builder: (context, state) => HomeView(
        name: state.pathParameters["name"]!,
        query: state.uri.queryParameters,
      ),
    ),
    GoRoute(
      path: "/menu",
      name: AppRouteName.menu,
      builder: (context, state) => MenuScreen(),
    ),
  ],
  errorPageBuilder: (context, state) => MaterialPage(child: ErrorPage()),
  // errorBuilder: (context, state) => ErrorPage(),
  //Both are correct but we have to use a single one.
);
