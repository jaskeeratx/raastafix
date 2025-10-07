import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:raastafix/components/custom_button.dart';
import 'package:raastafix/components/drop_down_menu.dart';
import 'package:raastafix/components/form_text_field.dart';
import 'package:raastafix/components/form_title.dart';
import 'package:raastafix/components/functional_capsule.dart';
import 'package:raastafix/components/functional_textfield.dart';
import 'package:raastafix/screens/issue_report.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';

class SosScreen extends StatefulWidget {
  const SosScreen({super.key});

  @override
  State<SosScreen> createState() => _SosScreenState();
}

class _SosScreenState extends State<SosScreen> {
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text('SOS Request', style: AppTextStyles.appBarTitle),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: width * 0.45,
                child: FunctionalCapsule(
                  postCategoryColor: Color(0xFFD32F2F),
                  postCategoryText: 'Emergency Assistance',
                  icon: Icons.report,
                ),
              ),
              FormTitle(titleText: 'Location'),
              FormTextField(formTextFieldText: 'Search address or drop pin'),
              SizedBox(width: width, child: Image.asset(AppImage.formMap)),
              FormTitle(titleText: 'Title'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: MyDropdownMenu(),
              ),
              FormTitle(titleText: 'Details'),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: width * 0.45,
                    child: FormTextField(
                      showIcon: true,
                      showText: false,
                      formTextFieldText: '',
                      icon: Icons.phone,
                    ),
                  ),
                  SizedBox(
                    width: width * 0.45,
                    child: FormTextField(
                      showIcon: true,
                      showText: false,
                      formTextFieldText: '',
                      icon: Icons.person_2,
                    ),
                  ),
                ],
              ),
              FormTitle(titleText: 'Description'),
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: TextField(
                  maxLength: 250,
                  maxLines: null,
                  minLines: 4,
                  textAlignVertical: TextAlignVertical.top,
                  readOnly: false,
                  decoration: InputDecoration(
                    hint: Text('Describe what happened...'),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        style: BorderStyle.solid,
                        width: 2,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.grey.shade400,
                        style: BorderStyle.solid,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
              FormTitle(titleText: 'Notify Contacts'),
              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  color: Color(0XFFF6F6F6),
                  child: Row(
                    children: [
                      Image.asset(AppImage.profileImage),
                      Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: Column(
                          children: [
                            Text(
                              'Jaskeerat Singh',
                              style: AppTextStyles.userPostTitle,
                            ),
                            Text('+91 7303413985'),
                          ],
                        ),
                      ),
                      Spacer(),
                      Icon(Icons.verified, color: Colors.green),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                  width: width,
                  height: height,
                  text: 'Send SOS',
                  color: Color(0xFFBB0000),
                  onTap: (GetSnackBar snack) {},
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(
                  width: width,
                  height: height,
                  text: 'Share live location',
                  color: Colors.black,
                  onTap: (GetSnackBar snack) {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
