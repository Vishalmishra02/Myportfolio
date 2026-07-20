import 'package:flutter/material.dart';

class SocialIcons extends StatelessWidget {
  const SocialIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FaIcon(FontAwesomeIcons.github, color: Colors.white),
        const SizedBox(width: 20),
        FaIcon(FontAwesomeIcons.linkedin, color: Colors.white),
        const SizedBox(width: 20),
        FaIcon(FontAwesomeIcons.instagram, color: Colors.white),
      ],
    );
  }
}
