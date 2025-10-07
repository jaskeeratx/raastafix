import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:raastafix/components/capsule_container.dart';
import 'package:raastafix/utils/app_image.dart';
import 'package:raastafix/utils/text_style.dart';

class UserPost extends StatelessWidget {
  final String userProfileText;
  final String postTime;
  final String postDate;
  final String postCategoryText;
  final Color postCategoryColor;
  final String postTitleText;
  final String postSubtitleText;
  final String postLocationText;
  final String postImageUrl;
  const UserPost({
    super.key,
    required this.userProfileText,
    required this.postCategoryColor,
    required this.postCategoryText,
    required this.postTime,
    required this.postDate,
    required this.postTitleText,
    required this.postSubtitleText,
    required this.postImageUrl,
    required this.postLocationText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width * 0.96,
      decoration: BoxDecoration(
        border: Border.all(width: 0.4, color: const Color(0xFFACACAC)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  child: Image.asset(AppImage.profileImage),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(userProfileText, style: AppTextStyles.userProfileName),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: CapsuleContainer(
                        postCategoryColor: postCategoryColor,
                        postCategoryText: postCategoryText,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text("$postTime . $postDate "),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(postTitleText, style: AppTextStyles.userPostTitle),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              postSubtitleText,
              style: AppTextStyles.userPostSubtitle,
              maxLines: 3,
            ),
          ),
          Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    height: Get.height * 0.4, // ~90% of screen height
                    width: Get.width * 0.9,
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(postImageUrl, fit: BoxFit.cover),
                  ),
                ),
              ),
              Positioned(
                top: 32,
                right: 24,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6.0,
                      vertical: 4,
                    ),
                    child: Text(
                      postLocationText,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Upvote
                Row(
                  children: [
                    Icon(Icons.arrow_upward, size: 20, color: Colors.grey[700]),
                    const SizedBox(width: 4),
                    Text("120", style: TextStyle(color: Colors.grey[700])),
                  ],
                ),

                // Comment
                Row(
                  children: [
                    Icon(
                      Icons.comment_outlined,
                      size: 20,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(width: 4),
                    Text("45", style: TextStyle(color: Colors.grey[700])),
                  ],
                ),

                // Share
                Row(
                  children: [
                    Icon(
                      Icons.share_outlined,
                      size: 20,
                      color: Colors.grey[700],
                    ),
                    const SizedBox(width: 4),
                    Text("Share", style: TextStyle(color: Colors.grey[700])),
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
