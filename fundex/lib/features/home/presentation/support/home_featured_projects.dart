import '../../../investment/domain/entities/fund_project.dart';

Iterable<FundProject> homeFeaturedProjects(
  List<FundProject> projects, {
  required bool signedIn,
}) {
  if (!signedIn) return projects.take(4);

  // Open before upcoming, retaining API order within each group.
  final open = projects.where((project) => project.projectStatus == 1);
  final upcoming = projects.where((project) => project.projectStatus == 0);
  return open.followedBy(upcoming).take(4);
}
