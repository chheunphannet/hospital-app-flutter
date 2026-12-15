import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/common/network/graph_ql_client.dart';
import 'package:hospital_app/features/auth/data/repositories/user_graphql_repository.dart';
import 'package:hospital_app/features/auth/presentation/cubit/user_graphql_cubit.dart';
import 'package:material_ui/material_ui.dart';

class InsertUserGraphqlPage extends StatelessWidget{
  const InsertUserGraphqlPage({super.key});
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<UserGraphqlRepository>(
      create: (_) => UserGraphqlRepositoryImpl(GraphQlClient.instant),
      child: BlocProvider(
        create: (context) => CreateUserCubit(context.read<UserGraphqlRepository>()),
        child: _InsertUserGraphqlPage(),
      ),
    );
  }
}

class _InsertUserGraphqlPage extends StatefulWidget {
  @override
  State<_InsertUserGraphqlPage> createState() => _InsertUserGraphqlPageState();
}

class _InsertUserGraphqlPageState extends State<_InsertUserGraphqlPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _rocketController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _rocketController.dispose();
    super.dispose();
  }

  void _onSubmit(BuildContext context) {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    FocusScope.of(context).unfocus();
    context.read<CreateUserCubit>().submitUser(
          name: _nameController.text.trim(),
          rocket: _rocketController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Insert User')),
      body: BlocConsumer<CreateUserCubit, CreateUserState>(
        listener: (context, state) {
          switch (state) {
            case CreateUserSuccess(:final user):
              _nameController.clear();
              _rocketController.clear();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Created ${user.name} (ID: ${user.id})')),
              );
            case CreateUserError(:final message):
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(message)),
              );
            case CreateUserInitial() || CreateUserSubmitting():
              break;
          }
        },
        builder: (context, state) {
          final isSubmitting = state is CreateUserSubmitting;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextFormField(
                    controller: _nameController,
                    enabled: !isSubmitting,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Please enter a name'
                            : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _rocketController,
                    enabled: !isSubmitting,
                    textInputAction: TextInputAction.done,
                    onFieldSubmitted: (_) =>
                        isSubmitting ? null : _onSubmit(context),
                    decoration: const InputDecoration(
                      labelText: 'Rocket',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                            ? 'Please enter a rocket'
                            : null,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed:
                        isSubmitting ? null : () => _onSubmit(context),
                    child: isSubmitting
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Text('Save User'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}