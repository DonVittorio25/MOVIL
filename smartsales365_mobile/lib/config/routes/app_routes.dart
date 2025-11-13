import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/admin_home_page.dart';
import '../../features/home/presentation/pages/cliente_home_page.dart';
import '../../features/home/presentation/pages/tecnico_home_page.dart'; // ✅ NUEVO

class AppRoutes {
  // 🔐 AUTH
  static const String login = '/login';
  static const String register = '/register';
  static const String resetPassword = '/reset-password';

  // 🏠 HOME
  static const String adminHome = '/admin';
  static const String clienteHome = '/home';
  static const String tecnicoHome = '/tecnico'; // ✅ NUEVO

  // 👨‍💼 ADMIN ROUTES
  static const String adminUsers = '/admin/users';
  static const String adminProducts = '/admin/products';
  static const String adminCategories = '/admin/categories';
  static const String adminSales = '/admin/sales';
  static const String adminReports = '/admin/reports';
  static const String adminSettings = '/admin/settings';

  // 🛒 CLIENT ROUTES
  static const String catalog = '/catalog';
  static const String productDetail = '/product/:id';
  static const String cart = '/cart';
  static const String myOrders = '/my-orders';
  static const String profile = '/profile';

  // 🔧 TECNICO ROUTES - ✅ NUEVO
  static const String tecnicoServices = '/tecnico/services';
  static const String tecnicoServiceDetail = '/tecnico/service/:id';
  static const String tecnicoWarranties = '/tecnico/warranties';
  static const String tecnicoProducts = '/tecnico/products';

  static final GoRouter router = GoRouter(
    initialLocation: login,
    routes: [
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: resetPassword,
        name: 'resetPassword',
        builder: (context, state) => const Placeholder(),
      ),

      // ==========================================
      // 👨‍💼 ADMIN ROUTES
      // ==========================================
      GoRoute(
        path: adminHome,
        name: 'adminHome',
        builder: (context, state) => const AdminHomePage(),
      ),

      GoRoute(
        path: adminUsers,
        name: 'adminUsers',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: adminProducts,
        name: 'adminProducts',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: adminCategories,
        name: 'adminCategories',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: adminSales,
        name: 'adminSales',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: adminReports,
        name: 'adminReports',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: adminSettings,
        name: 'adminSettings',
        builder: (context, state) => const Placeholder(),
      ),

      // ==========================================
      // 🛒 CLIENT ROUTES
      // ==========================================
      GoRoute(
        path: clienteHome,
        name: 'clienteHome',
        builder: (context, state) => const ClienteHomePage(),
      ),

      GoRoute(
        path: catalog,
        name: 'catalog',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: cart,
        name: 'cart',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: myOrders,
        name: 'myOrders',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: profile,
        name: 'profile',
        builder: (context, state) => const Placeholder(),
      ),

      // ==========================================
      // 🔧 TECNICO ROUTES - ✅ NUEVO
      // ==========================================
      GoRoute(
        path: tecnicoHome,
        name: 'tecnicoHome',
        builder: (context, state) => const TecnicoHomePage(),
      ),

      GoRoute(
        path: tecnicoServices,
        name: 'tecnicoServices',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: tecnicoWarranties,
        name: 'tecnicoWarranties',
        builder: (context, state) => const Placeholder(),
      ),

      GoRoute(
        path: tecnicoProducts,
        name: 'tecnicoProducts',
        builder: (context, state) => const Placeholder(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Error 404: Página no encontrada\n${state.uri}'),
      ),
    ),
  );
}
