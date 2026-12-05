
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/preference_choose/models/preference_model.dart';

class PreferenceData {

  static final List<PreferenceModel> data = [
    PreferenceModel(
        id: 'Political',
        icon: AssetImages.politicalIcon,
        label: 'Political',
        bg: AppColors.politicalColor.withAlpha(300),
      count: 21,
      description:
      'Political banners featuring party promotions, candidate profiles, and election campaign designs.',
    ),
    PreferenceModel(
      id: 'Religion',
      icon: AssetImages.religionIcon,
      label: 'Religious',
      bg: AppColors.religionColor.withAlpha(300),
      count: 51,
      description: 'Religious banners for festivals, poojas and special occasions.',
    ),
    PreferenceModel(
      id: 'Business & Corporate',
      icon: AssetImages.businessIcon,
      label: 'Business & Corporate',
      bg: AppColors.businessColor.withAlpha(300),
      count: 50,
      description: 'Banners for business launches, offers and corporate events.',
    ),
    PreferenceModel(
      id: 'Achievements & Events',
      icon: AssetImages.cupIcon,
      label: 'Achievements & Events',
      bg: AppColors.cupColor.withAlpha(300),
      count: 50,
      description: 'Banners for awards, achievements and special events.',
    ),
    PreferenceModel(
      id: 'Health',
      icon: AssetImages.healthIcon,
      label: 'Health & Awareness',
      bg: AppColors.politicalColor.withAlpha(300),
      count: 30,
      description: 'Health awareness and medical camp banners.',
    ),
    PreferenceModel(
      id: 'Personal & Family',
      icon: AssetImages.personalIcon,
      label: 'Personal & Family',
      count: 40,
      description: 'Birthday, wedding and family function banners.',
      bg: AppColors.businessColor.withAlpha(40),
    ),
  ];

}

