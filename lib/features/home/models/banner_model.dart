class BannerModel {
  final String id;
  final String title;
  final int price;
  final String imageUrl;
  final bool isPremium;
  final String? categoryId;
  final String? subCategory;
  final double? offer;

  const BannerModel({
    required this.id, required this.title, required this.price,  this.imageUrl = '',  this.isPremium = false,  this.categoryId,  this.subCategory, this.offer});
}