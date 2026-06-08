import 'package:go_router/go_router.dart';
import 'package:lucie/features/auth/presentation/pages/home_page.dart';
import 'package:lucie/features/auth/presentation/pages/login_with_google.dart';
import 'package:lucie/features/auth/presentation/pages/wrapper.dart';

final appRouter = GoRouter(

  initialLocation: "/",
  routes: [
  GoRoute(path: "/", builder: (context, state) => Wrapper(), ),
  GoRoute(path: "/liginWithGoogle", builder: (context, state) => LoginWithGoogle(), ),
  GoRoute(path: "/homePage", builder: (context, state) => HomePage(), ),
]);