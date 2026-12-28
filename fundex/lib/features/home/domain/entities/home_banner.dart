enum HomeBannerAction { page, register }

class HomeBanner {
  const HomeBanner(
    this.id,
    this.image,
    this.url, {
    this.action = HomeBannerAction.page,
  });

  final String id;
  final String image;
  final String url;
  final HomeBannerAction action;
}
