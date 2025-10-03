import 'package:flutter/material.dart';
import '../atoms/custom_avatar.dart';
import '../atoms/custom_text.dart';

class UserProfileHeader extends StatelessWidget {
  final String imageUrl;
  final String userName;
  final String userHandle;

  const UserProfileHeader({
    super.key,
    required this.imageUrl,
    required this.userName,
    required this.userHandle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomAvatar(imageUrl: imageUrl, radius: 45),
        const SizedBox(width: 16.0),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              text: userName,
              fontSize: 22.0,
              color: Colors.black87,
            ),
            const SizedBox(height: 5.0),
            CustomText(
              text: userHandle,
              fontSize: 16.0,
              color: Colors.grey.shade600,
            ),
          ],
        )
      ],
    );
  }
}