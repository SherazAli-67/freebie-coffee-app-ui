import 'package:freebie_coffee_app_ui/presentation/screens/cart_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/coffee_detail_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/favorites_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/home_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/profile_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/shell_screen.dart';
import 'package:freebie_coffee_app_ui/presentation/screens/welcome_screen.dart';
import 'package:go_router/go_router.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.welcome.routeName,
  routes: [
    GoRoute(
      path: NamedRoutes.welcome.routeName,
      builder: (ctx, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: NamedRoutes.productDetail.routeName,
      builder: (ctx, state) => CoffeeDetailScreen(productId: state.pathParameters['id'] ?? ''),
    ),
    StatefulShellRoute.indexedStack(
      builder: (ctx, state, navigationShell) => ShellScreen(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.home.routeName,
              builder: (ctx, state) => const HomeScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.favorites.routeName,
              builder: (ctx, state) => const FavoritesScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.cart.routeName,
              builder: (ctx, state) => const CartScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: NamedRoutes.profile.routeName,
              builder: (ctx, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

enum NamedRoutes {
  welcome('/welcome'),
  home('/home'),
  favorites('/favorites'),
  cart('/cart'),
  profile('/profile'),
  productDetail('/product/:id');

  final String routeName;
  const NamedRoutes(this.routeName);

  String pathWithId(String id) => routeName.replaceFirst(':id', id);
}
