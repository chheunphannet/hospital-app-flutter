import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/common/network/graph_ql_client.dart';
import 'package:hospital_app/features/auth/data/datasources/capsule_remote_data_source.dart';
import 'package:hospital_app/features/auth/data/repositories/capsule_repository.dart';
import 'package:hospital_app/features/auth/presentation/cubit/capsule_cubit.dart';
import 'package:material_ui/material_ui.dart';

class CapsulesPage extends StatelessWidget {
  const CapsulesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<CapsuleRepository>(
      create: (_) => CapsuleRepositoryImpl(CapsuleRemoteDataSource(GraphQlClient.instant)),
      child: BlocProvider(
        create: (context) => CapsuleCubit(context.read<CapsuleRepository>()),
        child: const GraphqlPostmanPage(),
      ),
    );
   
  }
}

class GraphqlPostmanPage extends StatelessWidget{
  const GraphqlPostmanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpaceX Capsules'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            // 2. Call Cubit methods directly via context.read (no UI rebuild)
            onPressed: () => context.read<CapsuleCubit>().loadCapsules(),
          ),
        ],
      ),
      // 3. Rebuild UI automatically whenever CapsuleCubit emits a new state
      body: BlocBuilder<CapsuleCubit, CapsuleState>(
        builder: (context, state) {
          return switch (state) {
            CapsuleInitial() || CapsuleLoading() => const Center(
                child: CircularProgressIndicator(),
              ),
            CapsuleError(:final message) => Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () =>
                          context.read<CapsuleCubit>().loadCapsules(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            CapsuleLoaded(:final capsules) => capsules.isEmpty
                ? const Center(child: Text('No capsules found.'))
                : ListView.builder(
                    itemCount: capsules.length,
                    itemBuilder: (context, index) {
                      final capsule = capsules[index];
                      return ListTile(
                        title: Text('${capsule.type} (${capsule.id})'),
                        subtitle: Text('Status: ${capsule.status}'),
                        trailing: Text('Reused: ${capsule.reuseCount}x'),
                      );
                    },
                  ),
          };
        },
      ),
    );
  }
}