import '../../../investment/domain/entities/fund_project.dart';

Iterable<FundProject> homeFeaturedProjects(List<FundProject> projects) {
  // Retain API order within each status before limiting the combined list.
  final open = projects.where((project) => project.projectStatus == 1);
  final upcoming = projects.where((project) => project.projectStatus == 0);
  final operating = projects.where((project) => project.projectStatus == 4);
  return open.followedBy(upcoming).followedBy(operating).take(4);
}
