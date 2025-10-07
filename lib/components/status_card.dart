import 'package:flutter/material.dart';
import 'package:raastafix/utils/text_style.dart';

class StatusCard extends StatelessWidget {
  final int statusCardValue;
  final String statusCardLablel;
  final String statusCardImage;
  const StatusCard({
    super.key,

    required this.statusCardValue,
    required this.statusCardLablel,
    required this.statusCardImage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(statusCardImage),
        Padding(
          padding: const EdgeInsets.only(left: 4.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text(
                  statusCardValue.toString(),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.statusCardValue,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 2.0),
                child: Text(
                  statusCardLablel,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.statusCardLabel,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
