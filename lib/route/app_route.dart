import 'package:go_router/go_router.dart';
import 'package:go_router_tutorial/view/home_view.dart';
import 'package:go_router_tutorial/view/login_view.dart';
import 'package:go_router_tutorial/route/app_route_name.dart';
import 'package:go_router_tutorial/view/menu_screen.dart';

GoRouter appRouter = GoRouter(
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
      routes: [
        GoRoute(
          path: AppRouteName.menu,
          name: AppRouteName.menu,
          builder: (context, state) => MenuScreen(),
        ),
      ],
    ),
  ],
);
