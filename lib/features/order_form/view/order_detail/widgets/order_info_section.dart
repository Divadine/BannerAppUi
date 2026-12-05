import 'package:banner_app/core/shared_widgets/app_text.dart';
import 'package:banner_app/core/themes/app_colors.dart';
import 'package:banner_app/core/utils/app_ui_helper.dart';
import 'package:banner_app/features/order_form/view/preview/widgets/data_rows.dart';
import 'package:banner_app/features/order_form/view/price_summary/widgets/price_row_label_amount.dart';
import 'package:flutter/material.dart';

class OrderInfoSection extends StatefulWidget {
  const OrderInfoSection({super.key});

  @override
  State<OrderInfoSection> createState() => _OrderInfoSectionState();
}

class _OrderInfoSectionState extends State<OrderInfoSection> {
  int? openIndex = 1;

  void toggle(int i) => setState(() => openIndex = openIndex == i ? null : i);

  Widget header(String title, int i) {
    return InkWell(
      onTap: () => toggle(i),
      child: Row(
        children: [
          Expanded(
            child: AppText(text: title, fontSize: 14, fontWeight: FontWeight.w500),
          ),
          Icon(openIndex == i? Icons.keyboard_arrow_up: Icons.keyboard_arrow_down),

        ],
      ).pad(15),
    );
  }

  Widget body(List<Widget> children) {
    return Container(
      width: double.infinity,
      color: AppColors.white,
      padding:  EdgeInsets.symmetric(vertical: 14),
      child: Column(spacing: 14, children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.textFieldBorder, width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Column(
          children: [

            header('Price Summary', 0),
            if (openIndex == 0)
              body([
                PriceRow(label: 'Template price', value: '₹2000'),
                PriceRow(label: 'Instagram Post', value: '₹200'),
                PriceRow(label: 'Total', value: '₹2400', bold: true),
              ]),
            const Divider(height: 1),


            header('Payment Summary', 1),
            if (openIndex == 1)
              body([
                PriceRow(label: 'Total Amount', value: '₹ 2400', ),
                PriceRow(label: 'Advance paid', value: '₹ 1000', valueColor: Colors.green),
                PriceRow(label: 'Remaining Balance', value: '₹ 1400', ),
                DataRows(label: 'Payment Method', labelValues: 'UPI'),
                DataRows(
                  label: 'Payment Status',
                  valueWidget: AppText(
                    text: 'Advance paid',
                    color: Colors.green,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ]),
            const Divider(height: 1),


            header('Personal details', 2),
            if (openIndex == 2)
              body([
                DataRows(label: 'Name', labelValues: 'Floyd Conn'),
                DataRows(label: 'Mobile Number', labelValues: '6381694891'),
              ]),
            const Divider(height: 1),


            header('Banner Information', 3),
            if (openIndex == 3)
              body([
                DataRows(label: 'Banner Size', labelValues: '9 X 16'),
                DataRows(label: 'Delivery Time', labelValues: '6 to 10 hours'),
              ]),
          ],
        ),
      ),
    ).pad();
  }
}