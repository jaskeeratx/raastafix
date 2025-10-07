import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raastafix/components/capsule_container.dart';
import 'package:raastafix/utils/text_style.dart';

class OldReports extends StatelessWidget {
  final String reportCategoryText;
  final Color reportCategoryColors;
  final String oldReportText;
  final String oldReportTimeAndDistance;
  final String oldReportImageUrl;

  const OldReports({
    super.key,
    required this.reportCategoryText,
    required this.reportCategoryColors,
    required this.oldReportText,
    required this.oldReportTimeAndDistance,
    required this.oldReportImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 107, // minimum height
      ),
      padding: const EdgeInsets.all(8), // padding inside container
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: const Color.fromARGB(148, 132, 132, 132),
        ),
        borderRadius: BorderRadius.circular(
          12,
        ), // rounded corners for container
      ),
      child: Row(
        children: [
          // Rounded image using ClipRRect
          ClipRRect(
            borderRadius: BorderRadius.circular(8), // slightly circular
            child: SizedBox(
              height: Get.height * 0.07,
              width: Get.height * 0.09,
              child: Image.asset(oldReportImageUrl, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 8), // space between image and column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center, // center vertically
              children: [
                CapsuleContainer(
                  postCategoryColor: reportCategoryColors,
                  postCategoryText: reportCategoryText,
                ),
                const SizedBox(height: 4),
                Text(
                  oldReportText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.lock_clock_outlined, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      oldReportTimeAndDistance,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
