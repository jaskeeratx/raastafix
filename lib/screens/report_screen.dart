import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raastafix/components/capsule_container.dart';
import 'package:raastafix/components/old_reports.dart';
import 'package:raastafix/components/toggle_button.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';
import 'package:step_progress/step_progress.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  int selectedIndex = 0; // -1 = none selected

  // List of buttons with text and icon
  final List<Map<String, dynamic>> buttons = [
    {'text': 'Pending', 'icon': Icons.pending},
    {'text': 'Completed', 'icon': Icons.check_circle},
    {'text': 'Ongoing', 'icon': Icons.access_time},
  ];

  get stepProgressController => null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reports', style: AppTextStyles.homeTitle)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(buttons.length, (index) {
                return ToggleButtonIcon(
                  toggleButtonText: buttons[index]['text'],
                  toggleButtonIcon: buttons[index]['icon'],
                  isSelected: selectedIndex == index,
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                );
              }),
            ),

            // Example content for selected button
            // Text(
            //   selectedIndex == -1
            //       ? 'No report selected'
            //       : 'Showing ${buttons[selectedIndex]['text']} reports',
            //   style: const TextStyle(fontSize: 18),
            // ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 8),
              child: Text(
                "Current Reports",
                style: AppTextStyles.headerTitleText,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                width: Get.width,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: const Color.fromARGB(255, 83, 81, 81),
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),

                child: Container(
                  decoration: BoxDecoration(),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: Row(
                          children: [
                            Container(
                              height: 100,
                              width: Get.width * 0.3,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Image.asset(
                                AppImage.userPostImage,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Minor collision at Sector 12\nroundabout",
                                    style: AppTextStyles.reportTitle,
                                    maxLines: 2,
                                  ),
                                  CapsuleContainer(
                                    postCategoryColor: Colors.red,
                                    postCategoryText: "RoadAccident",
                                  ),
                                  SizedBox(height: 12),
                                  Text(
                                    'Report id - 128-987-098',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 300,
                        child: StepProgress(
                          totalSteps: 3,
                          stepSize: 20,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 15,
                          ), // smaller padding
                          lineTitles: const ['Pending', 'Completed'],
                          controller: stepProgressController,
                          nodeIconBuilder: (index, completedStepIndex) {
                            return Icon(
                              index <= completedStepIndex
                                  ? Icons.check
                                  : Icons.more_horiz,
                              color: Colors.black,
                              size: 8, // smallern icons
                            );
                          },
                          theme: const StepProgressThemeData(
                            defaultForegroundColor: Colors.black,
                            activeForegroundColor: Colors.red,
                            lineLabelAlignment: Alignment.bottomCenter,
                            lineLabelStyle: StepLabelStyle(
                              defualtColor: Colors.black,
                              activeColor: Colors.black,
                              titleStyle: TextStyle(
                                fontSize: 12,
                              ), // smaller label text
                            ),
                            stepLineSpacing: 2, // reduce spacing
                            stepLineStyle: StepLineStyle(
                              lineThickness: 3, // thinner line
                              borderRadius: Radius.circular(1),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Your reports', style: AppTextStyles.headerTitleText),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: OldReports(
                reportCategoryText: "Pothole",
                reportCategoryColors: Colors.black,
                oldReportText: 'Big pothole in sector 18',
                oldReportTimeAndDistance: "8 min ago · 0.8 km",
                oldReportImageUrl: AppImage.pothole,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: OldReports(
                reportCategoryText: "Road Accident",
                reportCategoryColors: Colors.red,
                oldReportText: "Accident on highway 2 dead",

                oldReportTimeAndDistance: "8 min ago · 0.8 km",
                oldReportImageUrl: AppImage.userPostImage,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: OldReports(
                reportCategoryText: "Pothole",
                reportCategoryColors: Colors.black,
                oldReportText: 'Big pothole in sector 18',
                oldReportTimeAndDistance: "8 min ago · 0.8 km",
                oldReportImageUrl: AppImage.pothole,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: OldReports(
                reportCategoryText: "Road Accident",
                reportCategoryColors: Colors.red,
                oldReportText: "Accident on highway 2 dead",

                oldReportTimeAndDistance: "8 min ago · 0.8 km",
                oldReportImageUrl: AppImage.userPostImage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
