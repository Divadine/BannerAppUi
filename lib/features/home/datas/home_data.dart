
import 'package:banner_app/features/home/models/banner_model.dart';
import 'package:banner_app/features/home/models/offer_model.dart';

class HomeData {
  static const List<OfferModel> offers = [
    OfferModel(
      id: '1',
      title: 'Festive Season Offer',
      subTitle: 'Get 20% off on selected banner designs',
      tag: 'Political',
      imageUrl:
      'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'


    ),
    OfferModel(
      id: '2',
      title: 'Wedding Special',
      subTitle: 'Flat 15% off on wedding banners',
      tag: 'Wedding',
      imageUrl:
      'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'

    ),
    OfferModel(
      id: '3',
      title: 'Birthday Bash',
      subTitle: 'Make birthdays special with new designs',
      tag: 'Birthday',
      imageUrl:
      'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'

    ),
  ];

  static const List<BannerModel> upcoming = [
    BannerModel(id: 'u1', title: 'Wedding Banner', price: 1200,isPremium: true,offer: 20,
        imageUrl:
        'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'
    ),
    BannerModel(id: 'u2', title: 'Baby Birthday', price: 1200,isPremium: true,offer: 30,
      imageUrl:
        'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'
    ),
    BannerModel(id: 'u3', title: 'Housewarming', price: 1000,isPremium: true,offer: 40,
    imageUrl:
        "https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ"
    ),
  ];

  static const List<BannerModel> popular = [
    BannerModel(id: 'p1', title: 'Baby Birthday', price: 1200,isPremium: true,offer: 50,
      imageUrl:
      'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'

    ),
    BannerModel(id: 'p2', title: 'Diwali Banner', price: 1200,isPremium: true,offer: 60,
      imageUrl:
      'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'

    ),
    BannerModel(id: 'p3', title: 'Pongal Banner', price: 900,isPremium: true,offer: 70,
    imageUrl:
    'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ'

    ),
  ];
}