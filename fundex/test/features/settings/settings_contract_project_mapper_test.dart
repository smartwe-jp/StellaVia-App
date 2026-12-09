import 'package:company_api_runtime/company_api_runtime.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/settings/presentation/support/settings_contract_project_mapper.dart';

void main() {
  final file = {
    'url': 'https://example.org/document.pdf',
    'name': '契約成立時書面.pdf',
    'createTime': '2026-12-09',
  };
  test(
    'keeps project files and every application including cancelled and empty records',
    () {
      final row = UserInvestmentContractProjectPdfDto.fromJson({
        'projectId': 7,
        'projectName': 'Fund',
        'list': [
          {
            'urls': [file],
          },
        ],
        'processList': [
          for (var i = 0; i <= 5; i++)
            {
              'processId': 'application-$i',
              'status': i,
              'urls': i == 4
                  ? [
                      {'url': 'invalid'},
                    ]
                  : [file],
            },
          {'processId': 'application-5', 'status': 5, 'urls': []},
        ],
      });
      final project = mapContractProjects([row]).single;
      expect(project.documents.length, 1);
      expect(
        project.applications.map((a) => a.status),
        orderedEquals([0, 1, 2, 3, 4, 5]),
      );
      expect(project.applications[4].documents.single.hasAvailablePdf, isFalse);
      expect(project.applications.last.processId, 'application-5');
      expect(project.applications.last.documents.length, 2);
      expect(project.availablePdfCount, 6);
      expect(project.latestUpdatedAt, DateTime(2026, 12, 9));
    },
  );

  test(
    'supports legacy project-only responses and applications without documents or IDs',
    () {
      final legacy = UserInvestmentContractProjectPdfDto.fromJson({
        'projectName': 'Legacy',
        'list': [
          {
            'urls': [file],
          },
        ],
      });
      final current = UserInvestmentContractProjectPdfDto.fromJson({
        'projectName': 'New',
        'processList': [
          {'status': 1},
          {'status': 5},
        ],
      });
      final projects = mapContractProjects([legacy, current]);
      expect(projects.first.applications, isEmpty);
      expect(projects.first.availablePdfCount, 1);
      expect(projects.last.applications.length, 2);
      expect(projects.last.availablePdfCount, 0);
    },
  );
}
