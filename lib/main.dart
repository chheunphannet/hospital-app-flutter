import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:hospital_app/common/di/get_it_init.dart';
import 'package:hospital_app/common/widgets/custom_app_bar.dart';
import 'package:hospital_app/features/auth/bloc/auth_bloc.dart';
import 'package:hospital_app/features/auth/bloc/auth_event.dart';
import 'package:hospital_app/features/auth/presentation/pages/glassmorphism_bottom_nav.dart';
import 'package:hospital_app/features/auth/presentation/pages/graphql_postman_page.dart';
import 'package:hospital_app/features/auth/presentation/pages/licese_page.dart';
import 'package:hospital_app/features/auth/presentation/pages/login_page.dart';
import 'package:hospital_app/features/auth/presentation/pages/main_screen_with_nav.dart';
import 'package:hospital_app/features/auth/presentation/pages/profile_tap_page.dart';
import 'package:hospital_app/features/auth/presentation/pages/register_page.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hospital_app/common/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  await configureInjection();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<AuthBloc>()..add(AuthCheckRequested()),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: _routes,
      ),
    );
  }
}

final _routes = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreenWithNavBar(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) =>
                  Scaffold(appBar: CustomAppBar(title: 'Orienda Hospital')),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/packages',
              builder: (context, state) => const GlassmorphismBottomNavPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/appointment',
              builder: (context, state) => const LicenseView(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => ProfileTabPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
  ],
);
