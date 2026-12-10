import 'package:banner_app/features/drafts/model/draft_model.dart';

final List<DraftModel> drafts = [
  DraftModel(
    id: '1',
    imageUrl: 'https://picsum.photos/id/101/400/300',
    title: 'Birthday Banner',
    editedDate: '10 Dec 2026',
    status: 'Draft',
  ),
  DraftModel(
    id: '2',
    imageUrl: 'https://picsum.photos/id/102/400/300',
    title: 'Wedding Invitation',
    editedDate: '09 Dec 2026',
    status: 'Draft',
  ),
  DraftModel(
    id: '3',
    imageUrl: 'https://picsum.photos/id/103/400/300',
    title: 'Business Promotion',
    editedDate: '08 Dec 2026',
    status: 'Completed',
  ),
];