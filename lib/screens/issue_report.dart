import 'package:flutter/material.dart';
import 'package:raastafix/components/form_catergory_chip.dart';
import 'package:raastafix/components/form_text_field.dart';
import 'package:raastafix/components/form_title.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';

class IssueReport extends StatefulWidget {
  const IssueReport({super.key});

  @override
  State<IssueReport> createState() => _IssueReportState();
}

class _IssueReportState extends State<IssueReport> {
  String? selectedIncidentType;
  String? selectedSeverity;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Issue Reporting', style: AppTextStyles.appBarTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormTitle(titleText: 'Title'),
            FormTextField(formTextFieldText: 'Enter Report Title'),

            // 🔹 Type of Incident
            FormTitle(titleText: 'Type of Incident'),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: [
                for (final type in [
                  'Collision',
                  'Hit & Run',
                  'Road Hazard',
                  'Breakdown',
                  'Other',
                ])
                  FormCategoryChip(
                    chipText: type,
                    isSelected: selectedIncidentType == type,
                    onTap: () {
                      setState(() {
                        selectedIncidentType = selectedIncidentType == type
                            ? null
                            : type;
                      });
                    },
                  ),
              ],
            ),

            // 🔹 Severity of Incident
            FormTitle(titleText: 'Severity of Incident'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Chips side
                  Expanded(
                    flex: 2,
                    child: Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        for (final severity in ['Minor', 'Moderate', 'Severe'])
                          FormCategoryChip(
                            chipText: severity,
                            isSelected: selectedSeverity == severity,
                            onTap: () {
                              setState(() {
                                selectedSeverity = selectedSeverity == severity
                                    ? null
                                    : severity;
                              });
                            },
                          ),
                      ],
                    ),
                  ),

                  // Report Number side
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        const Text(
                          'Report Number',
                          style: AppTextStyles.formTitle,
                        ),
                        const SizedBox(height: 6),
                        SizedBox(
                          width: width * 0.4,
                          child: FormTextField(
                            readOnly: true,
                            formTextFieldText: 'Auto Generated',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 🔹 Upload Images
            FormTitle(titleText: 'Upload Images'),
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.only(top: 12.0),
                child: Container(
                  height: height * 0.07,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(53, 214, 202, 202),
                    borderRadius: BorderRadius.circular(32),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cloud_upload_outlined),
                      SizedBox(width: 6),
                      Text('Tap to upload or take photos'),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                3,
                (_) => SizedBox(
                  height: height * 0.1,
                  width: width * 0.3,
                  child: Image.asset(AppImage.userPostImage),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Add up to 6 images to help reviewers assess the incident.',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),

            // 🔹 Location
            FormTitle(titleText: 'Location'),
            FormTextField(formTextFieldText: 'Search address or drop pin'),
            SizedBox(
              height: height * 0.25,
              width: width,
              child: Image.asset(AppImage.formMap),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width * 0.45,
                  child: FormTextField(formTextFieldText: 'Lat: 28.09'),
                ),
                SizedBox(
                  width: width * 0.45,
                  child: FormTextField(formTextFieldText: 'Long: 77.09'),
                ),
              ],
            ),

            // 🔹 Date & Time
            FormTitle(titleText: 'Date & Time'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width * 0.45,
                  child: FormTextField(formTextFieldText: 'October 12, 2025'),
                ),
                SizedBox(
                  width: width * 0.45,
                  child: FormTextField(formTextFieldText: '2:35 PM'),
                ),
              ],
            ),

            // 🔹 Description
            FormTitle(titleText: "Description"),
            FormTextField(formTextFieldText: 'Describe what happened...'),

            // 🔹 Buttons
            Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xFFECECED),
                        width: 2,
                      ),
                      elevation: 0,
                      minimumSize: Size(width * 0.45, height * 0.06),
                      backgroundColor: const Color.fromARGB(181, 255, 252, 252),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Save Draft',
                      style: TextStyle(
                        color: Colors.grey,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      minimumSize: Size(width * 0.45, height * 0.06),
                      backgroundColor: const Color(0xFFBB0000),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Submit Report',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
