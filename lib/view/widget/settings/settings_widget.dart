import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SettingsWidget extends StatelessWidget {
  const SettingsWidget({
    super.key,
    required this.iconData,
    required this.title
  });

  final IconData iconData;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(iconData, size: 40.0, color: Colors.black38),
        Gap(20.0),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w500
                )
            ),
            Gap(10.0),

            Divider(
              height: 5.0,
              color: Colors.red,
              endIndent: 10.0,
              indent: 10.0,
              thickness: 5.0,
            )
          ],
        )
      ],
    );
  }
}