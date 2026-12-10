import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_dropdown_field.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/upload_ref_image.dart';
import 'package:banner_app/features/request/model/request_modal.dart';
import 'package:banner_app/features/request/widgets/card_container.dart';
import 'package:banner_app/features/request/widgets/request_widget.dart';
import 'package:banner_app/features/tickets/data/drop_down_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateOrderTicketForm extends ConsumerStatefulWidget{
  final RequestModal requestData;
  const CreateOrderTicketForm({super.key, required this.requestData});


  @override
  ConsumerState<CreateOrderTicketForm> createState() => _CreateOrderTicketFormState();
}

class _CreateOrderTicketFormState extends ConsumerState<CreateOrderTicketForm> {

  String? selectedValue;
  String? selectedIssueType;
  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(thirdFormProvider);
    final notifier = ref.read(thirdFormProvider.notifier);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Create Ticket',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap:() => AppRoutes.pop(),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.loginGr1, AppColors.loginGr2],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          spacing: 10,
          children: [
            CardContainer(
              requestData: widget.requestData,
              onTap: () {},
            ),
        
            buildTextFieldWithHeading(
                title: 'Issue Category',
                fieldWidget: AppDropdownField(
                    value: selectedValue,
                    hintText: 'Select Issue Category',
                    items: issueCategory,
                    itemLabel: (item) => item,
                    onChanged: (v){
                      setState(() {
                        selectedValue=v;
                      });
                    }
                ),
            ),
        
            buildTextFieldWithHeading(
              title: 'Specify Issue Type',
              fieldWidget: AppDropdownField(
                  value: selectedIssueType,
                  hintText: 'Select Issue Category',
                  items: issueType,
                  itemLabel:  (item) => item,
                  onChanged: (v){
                    setState(() {
                      selectedIssueType=v;
                    });
                  }
              ),
            ),
        
        buildTextFieldWithHeading(
          title: 'Specify Issue Type',
          fieldWidget:AppTextField(
            hintText: 'Enter your issue subject ',
            textController: TextEditingController(),
            onChange: (String p1) {  },
            onSubmit: (String p1) {  },
        
          ),
        ),
        
            buildTextFieldWithHeading(
              title: 'Describe Your Issue',
              fieldWidget:AppTextField(
                hintText: 'Enter your issue subject ',
                textController: TextEditingController(),
                onChange: (String p1) {  },
                onSubmit: (String p1) {  },
        
              ),
            ),
        
            buildTextFieldWithHeading(
              title: 'Upload Supporting Image ',
              fieldWidget: UploadRefImage(
                photo: formState.photo,
                onUpload: notifier.pickImage,
                onRemove: notifier.removePhoto,
                onTapPhoto: () {  },
              ),
            ),
        
          ],
        ).pad(),
      ),

      bottomNavigationBar:
      AppButton(
          title: 'Submit ticket',
          onTap: (){
            AppRoutes.pushNamed(AppRoutes.ticketsScreen);
          },
        radius: BorderRadius.circular(12),
      ).pad(20),
    );
  }
}