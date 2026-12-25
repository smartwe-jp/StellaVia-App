import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/home/presentation/support/home_featured_projects.dart';
import 'package:fundex/features/investment/domain/entities/fund_project.dart';

void main() {
  FundProject fund(String id, int? status) =>
      FundProject(id: id, projectName: id, projectStatus: status);

  final projects = List<FundProject>.unmodifiable([
    fund('operating', 4),
    fund('upcoming A', 0),
    fund('closed', 3),
    fund('upcoming B', 0),
    fund('upcoming C', 0),
    fund('open A', 1),
    fund('open B', 1),
  ]);

  test('home filters and prioritizes before limiting to four', () {
    expect(homeFeaturedProjects(projects).map((p) => p.id), [
      'open A',
      'open B',
      'upcoming A',
      'upcoming B',
    ]);
  });

  test('no fallback for ended, failed or unknown statuses', () {
    final others = [
      for (final status in [2, 3, 5, 7, 99, null]) fund('other', status),
    ];
    expect(homeFeaturedProjects(others), isEmpty);
  });

  test('a short list only includes matching projects', () {
    expect(
      homeFeaturedProjects([
        fund('operating A', 4),
        fund('closed', 3),
        fund('operating B', 4),
        fund('upcoming', 0),
        fund('open', 1),
      ]).map((p) => p.id),
      ['open', 'upcoming', 'operating A', 'operating B'],
    );
  });
}
