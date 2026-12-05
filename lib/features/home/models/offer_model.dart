class OfferModel {
  final String id;
  final String title;
  final String subTitle;
  final String tag;
  final String imageUrl;

  const OfferModel({
    required this.id,
    required this.title,
    required this.subTitle,
    required this.tag,
    this.imageUrl = ''
  });
}
