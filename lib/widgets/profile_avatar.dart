import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 420,
      height: 420,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.cyan, width: 6),
      ),
      child: ClipOval(
        child: Image.asset("assets/images/profile.png", fit: BoxFit.cover),
      ),
    );
  }
}
