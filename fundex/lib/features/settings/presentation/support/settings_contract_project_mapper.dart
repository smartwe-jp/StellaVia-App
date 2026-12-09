import 'package:company_api_runtime/company_api_runtime.dart';
import 'settings_contract_document_models.dart';

SettingsContractProject _mapProject(UserInvestmentContractProjectPdfDto dto) {
  return SettingsContractProject(
    projectId: dto.projectId,
    projectName: dto.projectName,
    applications: [
      for (final row in dto.processList)
        SettingsContractApplication(
          processId: row.processId,
          status: row.status,
          documents: [_mapDocument(row.document)],
        ),
    ],
    documents: dto.documents.map(_mapDocument).toList(growable: false),
  );
}

SettingsContractDocument _mapDocument(UserInvestmentPdfDocumentDto dto) {
  return SettingsContractDocument(
    type: dto.type,
    description: dto.description?.trim().isNotEmpty == true
        ? dto.description!.trim()
        : 'PDF',
    files: dto.urls
        .map(
          (UserInvestmentPdfUrlDto file) => SettingsContractPdfFile(
            name: file.name,
            url: file.url?.trim(),
            createTime: file.createTime,
          ),
        )
        .toList(growable: false),
  );
}

List<SettingsContractProject> mapContractProjects(
  List<UserInvestmentContractProjectPdfDto> rows,
) {
  final Map<String, _ProjectAccumulator> mergedProjects =
      <String, _ProjectAccumulator>{};

  for (final dto in rows) {
    final project = _mapProject(dto);
    if (project.routeKey.isEmpty) continue;
    final key = '${project.projectId ?? ''}::${project.projectName}';
    final projectAccumulator = mergedProjects.putIfAbsent(
      key,
      () => _ProjectAccumulator(
        projectId: project.projectId,
        projectName: project.projectName,
      ),
    );

    for (final application in project.applications) {
      final id = application.processId?.trim();
      // Keep unidentified applications separate as they cannot be reliably matched.
      final key = id == null || id.isEmpty ? Object() : id;
      final group = projectAccumulator.applications.putIfAbsent(
        key,
        () => SettingsContractApplication(
          processId: id,
          status: application.status,
          documents: [],
        ),
      );
      group.documents.addAll(application.documents);
    }
    for (final document in project.documents) {
      final documentKey =
          '${document.type?.toString() ?? ''}::${document.description}';
      final documentAccumulator = projectAccumulator.documents.putIfAbsent(
        documentKey,
        () => _DocumentAccumulator(
          type: document.type,
          description: document.description,
        ),
      );
      for (final file in document.files) {
        final fileKey =
            '${file.url?.trim() ?? ''}::${file.name?.trim() ?? ''}::${file.createTime?.trim() ?? ''}';
        documentAccumulator.files.putIfAbsent(fileKey, () => file);
      }
    }
  }

  return mergedProjects.values
      .map((project) {
        return SettingsContractProject(
          projectId: project.projectId,
          projectName: project.projectName,
          applications: project.applications.values.toList(growable: false),
          documents: project.documents.values
              .map((document) {
                return SettingsContractDocument(
                  type: document.type,
                  description: document.description,
                  files: document.files.values.toList(growable: false),
                );
              })
              .toList(growable: false),
        );
      })
      .toList(growable: false);
}

class _ProjectAccumulator {
  _ProjectAccumulator({required this.projectId, required this.projectName});

  final String? projectId;
  final String projectName;
  final applications = <Object, SettingsContractApplication>{};
  final Map<String, _DocumentAccumulator> documents =
      <String, _DocumentAccumulator>{};
}

class _DocumentAccumulator {
  _DocumentAccumulator({required this.type, required this.description});

  final int? type;
  final String description;
  final Map<String, SettingsContractPdfFile> files =
      <String, SettingsContractPdfFile>{};
}
