
 import 'package:banner_app/features/home/models/banner_model.dart';

 class CategoryBannerData {

   static final List<BannerModel> political = [
     BannerModel(
       id: 'pol_1',
       title: 'TVK Poster',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Political',
       subCategory: 'Party Promotion',
       offer: 20
     ),
     BannerModel(
       id: 'pol_2',
       title: 'Election Campaign Poster',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       isPremium: true,
       categoryId: 'Political',
       subCategory: 'Election Campaign',
         offer: 30
     ),
   ];

   static final List<BannerModel> religion = [
     BannerModel(
       id: 'rel_1',
       title: 'Ayudha Pooja Banner',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Religion',
       subCategory: 'Ayudha pooja',
       offer: 40
     ),
     BannerModel(
       id: 'rel_2',
       title: 'Navaratri Banner',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       isPremium: true,
       categoryId: 'Religion',
       subCategory: 'Navaratri',
       offer: 70
     ),
   ];

   static final List<BannerModel> business = [
     BannerModel(
       id: 'biz_1',
       title: 'Grand Opening Banner',
       price: 1500,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Business & Corporate',
       subCategory: 'Shop Opening',
       offer: 67
     ),
     BannerModel(
       id: 'biz_2',
       title: 'Festival Offer Banner',
       price: 1300,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Business & Corporate',
       subCategory: 'Offers',
       offer: 25
     ),
   ];

   static final List<BannerModel> achievements = [
     BannerModel(
       id: 'ach_1',
       title: 'Award Winner Banner',
       price: 1000,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Achievements & Events',
       subCategory: 'Awards',
       offer: 45
     ),
     BannerModel(
       id: 'ach_2',
       title: 'Annual Day Banner',
       price: 1100,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Achievements & Events',
       subCategory: 'Events',
       offer: 56
     ),
   ];

   static final List<BannerModel> health = [
     BannerModel(
       id: 'hlt_1',
       title: 'Free Medical Camp',
       price: 900,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Health',
       subCategory: 'Medical Camp',
       offer: 44
     ),
     BannerModel(
       id: 'hlt_2',
       title: 'Blood Donation Banner',
       price: 900,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Health',
       subCategory: 'Awareness',
       offer: 23
     ),
   ];

   static final List<BannerModel> personal = [
     BannerModel(
       id: 'per_1',
       title: 'Baby Birthday',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       isPremium: true,
       categoryId: 'Personal & Family',
       subCategory: 'Birthday',
       offer: 99
     ),
     BannerModel(
       id: 'per_2',
       title: 'Wedding Banner',
       price: 1200,
       imageUrl:
       'https://fastly.picsum.photos/id/222/400/300.jpg?hmac=8tRkwWGjYy5QLj4IS6e2JP2ZNKA5HYlH5u4Z0bx5HgQ',
       categoryId: 'Personal & Family',
       subCategory: 'Wedding',
       offer: 100
     ),
   ];


   static final List<BannerModel> all = [
     ...political,
     ...religion,
     ...business,
     ...achievements,
     ...health,
     ...personal,
   ];
 }

 class SubCategoryData {
   static const Map<String, List<String>> dataDropDown = {
     'Political': ['All', 'Party Promotion', 'Candidate Profile', 'Election Campaign'],
     'Religion': ['All', 'Ayudha pooja', 'Gandhi Jayanti', 'Navaratri'],
     'Business & Corporate': ['All', 'Shop Opening', 'Offers'],
     'Achievements & Events': ['All', 'Awards', 'Events'],
     'Health': ['All', 'Medical Camp', 'Awareness'],
     'Personal & Family': ['All', 'Birthday', 'Wedding'],
   };

   static List<String> data(String categoryId) => dataDropDown[categoryId] ?? const ['All'];
 }