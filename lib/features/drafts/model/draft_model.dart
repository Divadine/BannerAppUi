class DraftModel {

  final String id;
  final String imageUrl;
  final String title;
  final String editedDate;
  final String status;

  const DraftModel({
    required this.imageUrl,
    required this.title,
    required this.editedDate,
    required this.status,
    required this.id,
  });
}