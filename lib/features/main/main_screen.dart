import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/features/category/category_preference/view/cat_pref_screen.dart';
import 'package:banner_app/features/home/views/home_screen.dart';
import 'package:banner_app/features/profile/profile_home_screen/views/profile_home_screen.dart';
import 'package:banner_app/features/request/view/request_screen.dart';
import 'package:banner_app/features/upload/view/upload_module_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_bottom_nav_bar.dart';
import 'main_tab_provider.dart';

class MainScreen extends ConsumerWidget {
  const MainScreen({super.key});

  static const pages = [
    HomeScreen(),
    CatPrefScreen(),
    UploadModuleScreen(),
     RequestScreen(),
    ProfileHomeScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(mainTabProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: index,
        onTap: (i) => ref.read(mainTabProvider.notifier).state = i,
      ),
    );
  }
}