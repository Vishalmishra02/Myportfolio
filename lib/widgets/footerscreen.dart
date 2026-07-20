import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Colors.white10, width: 1)),
        color: Color(0xff050816),
      ),
      child: isMobile
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Column(
                  children: [
                    const Text(
                      "© 2026 Vishal Mishra",
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Flutter Developer",
                      style: TextStyle(
                        color: Color(0xff00E5FF),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _social(Icons.code),
                        const SizedBox(width: 15),
                        _social(Icons.work),
                        const SizedBox(width: 15),
                        _social(Icons.email_outlined),
                      ],
                    ),
                  ],
                ),
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "© 2026 Vishal Mishra | Flutter Developer",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                Row(
                  children: [
                    _social(Icons.code),
                    const SizedBox(width: 15),
                    _social(Icons.work),
                    const SizedBox(width: 15),
                    _social(Icons.email_outlined),
                  ],
                ),
              ],
            ),
    );
  }

  static Widget _social(IconData icon) {
    return InkWell(
      borderRadius: BorderRadius.circular(25),
      onTap: () {},
      child: Container(
        height: 42,
        width: 42,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xff131A2B),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: const Color(0xff00E5FF), size: 20),
      ),
    );
  }
}
