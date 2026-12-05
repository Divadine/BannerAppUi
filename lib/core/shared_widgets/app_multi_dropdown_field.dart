import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:flutter/material.dart';
import 'app_icon_widget.dart';
import 'app_text.dart';

class AppMultiDropdownField<T> extends StatefulWidget {
  final List<T> values;
  final List<T> items;
  final String hintText;
  final String Function(T) itemLabel;
  final ValueChanged<List<T>> onChanged;
  final double? menuHeight;

  const AppMultiDropdownField({
    super.key,
    required this.values,
    required this.items,
    required this.hintText,
    required this.itemLabel,
    required this.onChanged,
    this.menuHeight,
  });

  @override
  State<AppMultiDropdownField<T>> createState() =>
      _AppMultiDropdownFieldState<T>();
}

class _AppMultiDropdownFieldState<T> extends State<AppMultiDropdownField<T>> {
  final MenuController _menuController = MenuController();
  bool _isOpen = false;

  void _toggleItem(T item) {
    final list = [...widget.values];
    list.contains(item) ? list.remove(item) : list.add(item);
    widget.onChanged(list);
  }

  void _removeItem(T item) {
    widget.onChanged([...widget.values]..remove(item));
  }

  Widget _chip(T item) {
    return Stack(
        children: [
          Container(
            padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.dropDownChipsBg,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: AppColors.textFieldBorder,width: 1.5)
            ),
            child:Text(widget.itemLabel(item), style:  TextStyle(fontSize: 12, color: AppColors.black)
            ),
          ),

          Positioned(
            right: -2,
            child: GestureDetector(
                onTap: () => _removeItem(item),
                child: AppIconWidget(assetPath: AssetImages.chipClose,size: 12,)
            ),
          ),
        ]
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraints) {
      return MenuAnchor(
        controller: _menuController,
        onOpen: () => setState(() => _isOpen = true),
        onClose: () => setState(() => _isOpen = false),
        style: MenuStyle(
          maximumSize: WidgetStateProperty.all(
            Size(constraints.maxWidth, widget.menuHeight ?? 300),
          ),
          minimumSize: WidgetStateProperty.all(Size(constraints.maxWidth, 0)),
          backgroundColor: WidgetStateProperty.all(AppColors.white),
          elevation: WidgetStateProperty.all(2),
          shape: WidgetStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
        menuChildren: widget.items.map((item) {
          final selected = widget.values.contains(item);
          return MenuItemButton(
            closeOnActivate: false,
            onPressed: () => _toggleItem(item),
            child: SizedBox(
              width: constraints.maxWidth - 25,
              child: Row(
                children: [
                  SizedBox(
                    height: 25,
                    width: 25,
                    child: Checkbox(
                      value: selected,
                      onChanged: (_) => _toggleItem(item),
                      activeColor: Colors.white,
                      checkColor: Colors.green,
                      // side: BorderSide(color: AppColors.textFieldBorder),
                      side: WidgetStateBorderSide.resolveWith((states) {
                        return BorderSide(
                          color: AppColors.textFieldBorder,
                          width: 1.5,
                        );
                      }),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: AppText(text: widget.itemLabel(item))),
                ],
              ),
            ),
          );
        }).toList(),
        builder: (context, controller, child) {
          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () =>
            controller.isOpen ? controller.close() : controller.open(),
            child: Container(
              constraints: const BoxConstraints(minHeight: 46),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border:
                Border.all(color: AppColors.textFieldBorder, width: 1.5),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: widget.values.isEmpty
                        ? AppText( text: widget.hintText,color: AppColors.greyText,)

                        : Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: widget.values.map(_chip).toList(),
                    ),
                  ),
                  AppIconWidget(
                    assetPath:
                    _isOpen ? AssetImages.dropUp : AssetImages.dropDown,
                    color: AppColors.black,
                  ).padRight(),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}