import 'package:banner_app/core/images/asset_images.dart';
import 'package:banner_app/core/routes/app_routes.dart';
import 'package:banner_app/core/shared_widgets/app_bar.dart';
import 'package:banner_app/core/shared_widgets/app_button.dart';
import 'package:banner_app/core/shared_widgets/app_icon_widget.dart';
import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/shared_widgets/app_text_field.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/auth/login/widgets/text_field_with_heading.dart';
import 'package:banner_app/features/call/widgets/calender_custamized.dart';
import 'package:banner_app/features/order_form/view/thirdform/third_form_provider.dart';
import 'package:banner_app/features/order_form/widgets/upload_ref_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CallRequestScreen  extends ConsumerStatefulWidget{
  const CallRequestScreen({super.key});


  @override
  ConsumerState<CallRequestScreen> createState() => _CallRequestScreenState();

}

class _CallRequestScreenState extends ConsumerState<CallRequestScreen> {


  final TextEditingController dateController = TextEditingController();
  final TextEditingController textController = TextEditingController();
  final List<String> preferredTimes = [
    '10 AM to 12 PM',
    '12 PM to 2 PM',
    '2 PM to 4 PM',
    '4 PM to 6 PM',
  ];
  String? selectedTime;
  DateTime? selectedDate;
  bool isSelected = false;
  bool isValueFilled = false;


  @override
  void initState() {
    super.initState();
    dateController.text = selectedDate?.toString() ?? '';
  }

  @override
  void dispose() {
    dateController.dispose();
    textController.dispose();
    super.dispose();
  }

  void isAllValueFilled(){
   setState(() {
     isValueFilled =
         textController.text.trim().isNotEmpty &&
             dateController.text.isNotEmpty &&
             selectedTime != null;
   });

  }

  Future<void> selectPreferredDate() async {
    final date = await showCustomDatePicker(
    context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
        dateController.text =
        '${date.day.toString().padLeft(2, '0')}/'
            '${date.month.toString().padLeft(2, '0')}/'
            '${date.year}';
      });

    }

    isAllValueFilled();
  }
  @override
  Widget build(BuildContext context){
    final formState = ref.watch(thirdFormProvider);
    final notifier = ref.read(thirdFormProvider.notifier);
    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: CustomAppBar(
        title: 'Call Request',
        titleColor: AppColors.white,
        leadingSvg: AssetImages.backButton,
        onLeadingTap: AppRoutes.pop,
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

            SizedBox(height: 10,),
            buildTextFieldWithHeading(
                title: 'Correction Details',
                fieldWidget: AppTextField(
                    hintText: 'Describe the change you need',
                    textController: textController,
                    onChange: (v){
                      isAllValueFilled();
                    },
                    onSubmit: (v){},
                )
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

            buildTextFieldWithHeading(
                title: 'Preferred Date',
                fieldWidget: AppTextField(
                    hintText: 'Select your date',
                    textController: dateController,
                    onChange: (v) {},
                    onSubmit: (v){},
                  suffixIcon:AppIconWidget(assetPath: AssetImages.calenderBanner).padRight(10),
                  onTap: selectPreferredDate,

                )
            ),

            SizedBox(height: 3),
            preferredTimeWidget(),



          ],
        ).pad(),
      ),

      bottomNavigationBar: AppButton(
          title: 'Book a Call',
          onTap: isValueFilled ?  (){
            AppRoutes.pushNamed(AppRoutes.bookedCallScreen);
          } : null,


        bgColor: isValueFilled ? AppColors.primaryButton : AppColors.textFieldBorder,
      ).pad(10),

    );
  }

  Widget preferredTimeWidget(){
    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Align(
            alignment: AlignmentGeometry.topLeft,
            child: AppText(text: 'Preferred Time',fontWeight: FontWeight.w600,fontSize: 15,),
          ),


          SizedBox(height: 10,),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: preferredTimes.map((time) {
              final isSelected =  selectedTime == time;
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: (){
                  setState(() {
                    selectedTime= time;
                  });
                  isAllValueFilled();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected ? AppColors.primaryButton : AppColors.textFieldBorder,
                      width: 1.5,
                    ),
                  ),
                  child: AppText(
                    text: time,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          )
















        ],
      ),

    );
  }
}