import 'package:flutter/material.dart';
import 'package:go_route_app/rootscreen.dart';
import 'package:go_route_app/router/route_name.dart';
import 'package:go_route_app/screens/cart/cart.dart';
import 'package:go_route_app/screens/home.dart';
import 'package:go_route_app/screens/product_detail.dart';
import 'package:go_route_app/screens/profile.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  //initial screen
  initialLocation: RouterName.home,
  routes: [
    //indexed keeps screen alive state
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          RootScreen(shell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouterName.home,
              builder: (context, state) => HomeScreen(),
              routes: [
                GoRoute(
                  path: RouterName.productDetail,
                  builder: (context, state) =>
                      ProductDetailScreen(productId: 12),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouterName.cart,
              builder: (context, state) => CartScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouterName.favorites,
              builder: (context, state) =>
                  const Scaffold(body: Center(child: Text('Favorites Screen'))),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RouterName.profile,
              builder: (context, state) => ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);
