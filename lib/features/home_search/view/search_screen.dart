import 'package:banner_app/core/constants/enum/search.dart';
import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/home/views/home_controllers.dart';
import 'package:banner_app/features/home/views/home_provider.dart';
import 'package:banner_app/features/home/widgets/banner_item_card.dart';
import 'package:banner_app/features/home/widgets/banner_section.dart';
import 'package:banner_app/features/home/widgets/section%20header.dart';
import 'package:banner_app/features/home_search/view/search_controller.dart';
import 'package:banner_app/features/home_search/view/search_provider.dart';
import 'package:banner_app/features/home_search/view/search_state.dart';
import 'package:banner_app/features/home_search/widgets/chips.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});
  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}
class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final SearchScreenController controller;

  @override
  void initState() {
    super.initState();
    controller = SearchScreenController(ref);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final home = ref.watch(homeProvider);
    final s = ref.watch(searchProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'Search',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
          AppColors.loginGr1,
          AppColors.loginGr2,
        ]),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller.searchText,
                  focusNode: controller.focus,
                  textInputAction: TextInputAction.search,
                  onChanged: controller.onChanged,
                  onSubmitted: controller.onSubmit,
                  decoration: InputDecoration(
                    hintText: 'Search banner name or occasion',
                    suffixIcon: s.query.isEmpty
                        ? null
                        : IconButton(
                      icon: const Icon(Icons.close, size: 25),
                      onPressed: controller.onClear,
                    ),
                    prefixIcon: AppIconWidget(assetPath: AssetImages.searchIconBanner,).pad(15),
                      filled: true,
                      fillColor: AppColors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: AppColors.textFieldBorder,width: 1.5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: AppColors.textFieldBorder,width: 1.5),
                      ),
                      // focusedBorder: OutlineInputBorder(
                      //   borderRadius: BorderRadius.circular(12),
                      //   borderSide: BorderSide(color: AppColors.primaryButton),
                      // ),
                    ),

                ),
              ),

              if (s.submitted) ...[
                const SizedBox(width: 12),
                InkWell(
                  onTap: controller.onFilterTap,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    height: 48,
                    width: 48,
                    alignment: Alignment.center,
                    child: AppIconWidget(assetPath: AssetImages.filterIcon)

                  ),
                ),
              ],
            ],
          ).padHorizontal(),

          const SizedBox(height: 12),
          Expanded(child: _body(s, home)),
        ],
      ),
    );
  }

  Widget _body(SearchState s, dynamic home) {
    if (s.submitted) return _results(s);
    if (s.suggestions.isNotEmpty) return _suggestions(s);
    return _idle(s, home);
  }


  Widget _idle(SearchState s, dynamic home) {
    return SingleChildScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (s.recent.isNotEmpty) ...[
            AppText(text: 'Recent Search', fontSize: 16, fontWeight: FontWeight.w500),
            _chips(s.recent),
          ],
          AppText(text: 'Recommended Search', fontSize: 16, fontWeight: FontWeight.w500),
          _chips(s.recommended),
          BannerSection(
            title: 'Popular Banner',
            items: home.popular,
            onSeeAll: controller.onSeeAllPopular,
            onItemTap: controller.onBannerTap,
          ),
        ],
      ).pad(14),
    );
  }

  Widget _chips(List<String> items) => Wrap(
    spacing: 10,
    runSpacing: 10,
    children: items
        .map((e) => SearchChip(label: e, onTap: () => controller.onPick(e)))
        .toList(),
  );


  Widget _suggestions(SearchState s) {
    return Align(
      alignment: Alignment.topCenter,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.textFieldBorder),
        ),
        child: ListView.builder(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: s.suggestions.length,
          itemBuilder: (_, i) {
            final text = s.suggestions[i];
            return InkWell(
              onTap: () => controller.onPick(text),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: AppText(text: text, fontSize: 13),
              ),
            );
          },
        ),
      ),
    );
  }


  Widget _results(SearchState s) {
    if (s.results.isEmpty) {
      return Center(child: AppText(text: 'No banners found', fontSize: 14));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(14),
      itemCount: s.results.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (_, i) {
        final item = s.results[i];
        return BannerItemCard(
          item: item,
          onTap: () => controller.onBannerTap(item),
        );
      },
    );
  }
}


