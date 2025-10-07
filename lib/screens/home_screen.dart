import 'package:flutter/material.dart';
import 'package:raastafix/components/action_button.dart';
import 'package:raastafix/components/status_card.dart';
import 'package:raastafix/components/user_post.dart';
import 'package:raastafix/screens/issue_report.dart';
import 'package:raastafix/screens/report_screen.dart';
import 'package:raastafix/screens/sos_screen.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: Icon(Icons.menu, size: 32),
        title: Text("Raasta Fix", style: AppTextStyles.homeTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(Icons.notifications, size: 26, color: Colors.black),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (value) {
          setState(() {
            _selectedIndex = value;
          });
          switch (value) {
            case 0:
              // Already on HomeScreen, do nothing or scroll to top
              break;
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ReportScreen()),
              );
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.report), label: "Reports"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.4, color: Color(0x75141414)),
                  ),
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          AppImage.issueFlag,
                          height: 46,
                          width: 49,
                        ),
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "134 Issues",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                            TextSpan(
                              text: " reported in the city",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 2),
                Stack(
                  children: [
                    SizedBox(
                      height: Get.height * 0.37, // ≈ 45% of screen height
                      width: Get.width,

                      child: Image.asset(AppImage.mapImage, fit: BoxFit.cover),
                    ),
                    Positioned(
                      bottom: 12,
                      right: 0,
                      left: 0,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 43),
                        child: ElevatedButton(
                          style: ButtonStyle(
                            shape: WidgetStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  16,
                                ), // 👈 curved corners
                              ),
                            ),
                            minimumSize: WidgetStateProperty.all(
                              Size(0, 60), // 👈 button width & height
                            ),
                            backgroundColor: WidgetStatePropertyAll(
                              Color(0xFFBB0000),
                            ),
                          ),
                          onPressed: () {
                            Get.to(IssueReport());
                          },
                          child: Text(
                            "Report an issue",
                            style: AppTextStyles.appBarTitle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(SosScreen());
                  },
                  child: ActionButton(
                    label: "SOS",
                    actionColor: Color(0xFFFF0000).withOpacity(0.15),
                    actionImage: AppImage.sosImage,
                  ),
                ),
                ActionButton(
                  label: "Blood Donation",
                  actionColor: Color(0xFFFF0000).withOpacity(0.15),
                  actionImage: AppImage.bloodDonationImage,
                ),
                ActionButton(
                  label: "Resolved",
                  actionColor: Color(0xFF00AA58).withOpacity(0.15),
                  actionImage: AppImage.checkmarkImage,
                ),
                ActionButton(
                  label: "Pending",
                  actionColor: Color(0xFFF3904E).withOpacity(0.15),
                  actionImage: AppImage.hourglassImage,
                ),
                ActionButton(
                  label: "Helpline",
                  actionColor: Color(0xFFD9D9D9).withOpacity(0.40),
                  actionImage: AppImage.helplineImage,
                ),
              ],
            ),
            SizedBox(height: 4),
            Container(
              height: Get.height * 0.08,
              width: Get.width * 0.88,
              decoration: BoxDecoration(
                border: Border.all(width: 0.4, color: const Color(0xFFACACAC)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  StatusCard(
                    statusCardImage: AppImage.alert,
                    statusCardValue: 124,
                    statusCardLablel: 'Pending',
                  ),

                  // ✅ Fixed height separator
                  SizedBox(
                    width: 24,
                    height: 40, // adjust to match card content
                    child: VerticalDivider(color: Colors.grey, thickness: 1),
                  ),

                  StatusCard(
                    statusCardImage: AppImage.clock,
                    statusCardValue: 456,
                    statusCardLablel: 'In Progress',
                  ),

                  SizedBox(
                    height: 40,
                    child: VerticalDivider(color: Colors.grey, thickness: 1),
                  ),

                  StatusCard(
                    statusCardImage: AppImage.completed,
                    statusCardValue: 78,
                    statusCardLablel: 'Completed',
                  ),
                ],
              ),
            ),
            SizedBox(height: 6),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: UserPost(
                userProfileText: "Angad Singh",
                postCategoryColor: Color(0xFFF00000),
                postCategoryText: 'Road Accident',
                postTime: '9:41 PM',
                postDate: 'Sep 17,2025',
                postTitleText: 'Huge pothole near RG Mall',
                postSubtitleText:
                    'Design vision "We aim to put people at the heart of our work by designing an inclusive, resilient and sustainable road network; admired for its functional elegance and usefulness, reflecting in its design.',
                postImageUrl: AppImage.userPostImage,
                postLocationText: 'Rohini sector 14',
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12.0),
              child: UserPost(
                userProfileText: "Angad Singh",
                postCategoryColor: Colors.black,
                postCategoryText: 'Road Pothole',
                postTime: '9:41 PM',
                postDate: 'Sep 17,2025',
                postTitleText: 'Huge pothole near RG Mall',
                postSubtitleText:
                    'Design vision "We aim to put people at the heart of our work by designing an inclusive, resilient and sustainable road network; admired for its functional elegance and usefulness, reflecting in its design.',
                postImageUrl: AppImage.userPostImage,
                postLocationText: 'Rohini sector 4',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen {
  const ProfileScreen();
}

class MapScreen {
  const MapScreen();
}
