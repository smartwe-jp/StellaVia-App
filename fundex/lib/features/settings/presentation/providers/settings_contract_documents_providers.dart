import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/network/app_network_providers.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../data/datasources/settings_contract_documents_remote_data_source.dart';
import '../support/settings_contract_document_models.dart';
import '../support/settings_contract_project_mapper.dart';

final settingsContractDocumentsRemoteDataSourceProvider =
    Provider<SettingsContractDocumentsRemoteDataSource>((ref) {
      return SettingsContractDocumentsRemoteDataSourceImpl(
        ref.watch(oaCoreHttpClientProvider),
        memberClient: ref.watch(memberCoreHttpClientProvider),
        clusterRouter: ref.watch(apiClusterRouterProvider),
      );
    });

final settingsContractProjectsProvider =
    FutureProvider.autoDispose<List<SettingsContractProject>>((ref) async {
      ref.watch(authSessionProvider);
      final user = await ref.watch(currentAuthUserProvider.future).catchError((
        Object _,
      ) {
        return null;
      });
      if (user == null) {
        return const <SettingsContractProject>[];
      }

      final rows = await ref
          .watch(settingsContractDocumentsRemoteDataSourceProvider)
          .fetchContractProjects(limit: 300, startPage: 1);
      return mapContractProjects(rows);
    });

final settingsContractProjectProvider = FutureProvider.family
    .autoDispose<SettingsContractProject?, String>((ref, projectKey) async {
      final projects = await ref.watch(settingsContractProjectsProvider.future);
      for (final project in projects) {
        if (project.routeKey == projectKey) {
          return project;
        }
      }
      return null;
    });
