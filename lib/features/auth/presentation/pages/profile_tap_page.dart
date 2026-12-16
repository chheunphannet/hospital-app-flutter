import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/bloc/auth_bloc.dart';
import 'package:hospital_app/features/auth/bloc/auth_state.dart';
import 'package:hospital_app/features/auth/presentation/pages/not_login_page.dart';
import 'package:hospital_app/features/auth/presentation/pages/profile_screen.dart';
import 'package:material_ui/material_ui.dart';

class ProfileTabPage extends StatelessWidget {
  const ProfileTabPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated && state.message != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(state.message!)));
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
        }
      },
      builder: (context, state) {
        if (state is AuthInitial || state is AuthLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state is AuthAuthenticated) {
          return ProfileScreen(user: state.user);
        }

        return const NotLoginPage();
      },
    );
  }
}