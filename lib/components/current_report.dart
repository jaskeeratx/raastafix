import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';

class CurrentReport extends StatelessWidget {
  final String reportTitleText;
  const CurrentReport({super.key, required this.reportTitleText});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.96,
      decoration: BoxDecoration(
        border: Border.all(width: 0.4, color: const Color(0xFFACACAC)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Image.asset(AppImage.userPostImage),
              Column(
                children: [
                  Text(reportTitleText, style: AppTextStyles.reportTitle),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
