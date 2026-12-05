import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/core/utils/app_utils.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_provider.dart';
import 'package:banner_app/features/order_form/view/fourthform/fourth_form_state.dart';
import 'package:banner_app/features/order_form/widgets/upload_ref_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PersonCard extends ConsumerStatefulWidget {
  final FourthFormState entry;
  final bool showDelete;
  const PersonCard({super.key, required this.entry, required this.showDelete});

  @override
  ConsumerState<PersonCard> createState() => _PersonCardState();
}

class _PersonCardState extends ConsumerState<PersonCard> {
  late final nameController = TextEditingController(text: widget.entry.name);
  late final subNameController = TextEditingController(text: widget.entry.subName);
  late final descController = TextEditingController(text: widget.entry.description);

  @override
  void dispose() {
    nameController.dispose();
    subNameController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(fourthFormProvider.notifier);
    final id = widget.entry.id;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
      ),
      child: Column(
        spacing: 10,
        children: [
          buildTextFieldWithHeading(
            isRequired: true,
            title: 'Name',
            trailing: widget.showDelete
                ? GestureDetector(
              onTap: () => notifier.remove(id),
              child: AppIconWidget(assetPath: AssetImages.deleteCard)
            )
                : null,
            fieldWidget: AppTextField(
              hintText: 'Enter name',
              textController: nameController,
              validator:(v) =>  AppUtils.validateName(v),
              onChange: (v) => notifier.setName(id, v),
              onSubmit: (v) {},
            ),
          ),
          buildTextFieldWithHeading(
            title: 'Sub name or role (Optional)',
            fieldWidget: AppTextField(
              hintText: 'Enter sub name or role',
              textController: subNameController,
              onChange: (v) => notifier.setSubName(id, v),
              onSubmit: (v) {},
            ),
          ),
          buildTextFieldWithHeading(
            isRequired: true,
            title: 'Description',
            fieldWidget: AppTextField(
              maxLines: 5,
              hintText: 'Enter short description',
              textController: descController,
              onChange: (v) => notifier.setDescription(id, v),
              onSubmit: (v) {},
            ),
          ),
          UploadRefImage(
            photo: widget.entry.photo,
            onUpload: () async {
              await notifier.pickImage(id);

            },
            onRemove: () => notifier.removePhoto(id),
            onTapPhoto: () {},
          ),
        ],
      ).pad(10),
    );
  }
}