import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/features/home/models/banner_model.dart';

List<BannerModel> banners = [
  BannerModel(
    id: '1',
    title: 'Baby Birthday',
    price: 500,
    imageUrl: 'https://template.canva.com/EAG1eZMCuqc/1/0/1600w-6nboeCbGWU4.jpg',
    isPremium: true,
    categoryId: 'cat_01',
    subCategory: 'Birthday',
    offer: 10.0,
    issue: 'payment related'
  ),
  BannerModel(
    id: '2',
    title: 'Wedding Invitation',
    price: 1000,
    imageUrl: 'https://template.canva.com/EAG1eZMCuqc/1/0/1600w-6nboeCbGWU4.jpg',
    isPremium: false,
    categoryId: 'cat_02',
    subCategory: 'Wedding',
    offer: 15.0,
      issue: 'payment related'
  ),
  BannerModel(
    id: '3',
    title: 'Business Promotion',
    price: 750,
    imageUrl:'assets/images/appTicket',//AppIconWidget(assetPath: AssetImages.appTicket),
    isPremium: true,
    categoryId: 'cat_03',
    subCategory: 'Business',
    offer: 5.0,
  ),
  BannerModel(
    id: '4',
    title: 'Happy Diwali',
    price: 300,
    imageUrl: 'https://template.canva.com/EAG1eZMCuqc/1/0/1600w-6nboeCbGWU4.jpg',
    isPremium: false,
    categoryId: 'cat_04',
    subCategory: 'Festival',
    offer: 20.0,
  ),
  BannerModel(
    id: '5',
    title: 'Engagement Invitation',
    price: 800,
    imageUrl: 'https://template.canva.com/EAG1eZMCuqc/1/0/1600w-6nboeCbGWU4.jpg',
    isPremium: true,
    categoryId: 'cat_02',
    subCategory: 'Wedding',
  ),
];