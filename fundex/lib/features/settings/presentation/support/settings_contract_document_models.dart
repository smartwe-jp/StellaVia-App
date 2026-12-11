class SettingsContractPdfFile {
  const SettingsContractPdfFile({this.name, this.url, this.createTime});

  final String? name;
  final String? url;
  final String? createTime;

  bool get hasUrl {
    final uri = Uri.tryParse(url?.trim() ?? '');
    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  DateTime? get createTimeDateTime {
    final raw = createTime?.trim() ?? '';
    if (raw.isEmpty) {
      return null;
    }
    return DateTime.tryParse(raw.replaceFirst(' ', 'T'));
  }
}

class SettingsContractDocument {
  const SettingsContractDocument({
    this.type,
    required this.description,
    this.files = const <SettingsContractPdfFile>[],
  });

  final int? type;
  final String description;
  final List<SettingsContractPdfFile> files;

  // ProjectPdfResponse type 4 is a 財産管理報告書.
  bool get isPeriodicReport => type == 4;

  bool get hasAvailablePdf =>
      files.any((SettingsContractPdfFile file) => file.hasUrl);
}

class SettingsContractApplication {
  const SettingsContractApplication({
    required this.processId,
    required this.status,
    required this.documents,
  });
  final String? processId;
  final int? status;
  final List<SettingsContractDocument> documents;
}

class SettingsContractProject {
  const SettingsContractProject({
    this.projectId,
    required this.projectName,
    this.documents = const <SettingsContractDocument>[],
    this.applications = const <SettingsContractApplication>[],
  });

  final String? projectId;
  final String projectName;
  final List<SettingsContractDocument> documents;

  final List<SettingsContractApplication> applications;

  Iterable<SettingsContractDocument> get allDocuments sync* {
    yield* documents;
    for (final application in applications) {
      yield* application.documents;
    }
  }

  String get routeKey {
    final normalizedProjectId = projectId?.trim() ?? '';
    if (normalizedProjectId.isNotEmpty) {
      return normalizedProjectId;
    }
    return projectName.trim();
  }

  int get availablePdfCount => allDocuments.fold<int>(
    0,
    (int total, SettingsContractDocument document) =>
        total +
        document.files
            .where((SettingsContractPdfFile file) => file.hasUrl)
            .length,
  );

  int get availableDocumentCount => allDocuments
      .where((SettingsContractDocument document) => document.hasAvailablePdf)
      .length;

  DateTime? get latestUpdatedAt {
    DateTime? latest;
    for (final document in allDocuments) {
      for (final file in document.files) {
        final timestamp = file.createTimeDateTime;
        if (timestamp == null) {
          continue;
        }
        if (latest == null || timestamp.isAfter(latest)) {
          latest = timestamp;
        }
      }
    }
    return latest;
  }
}
