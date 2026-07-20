import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final bool isMobile = width < 700;
    final bool isTablet = width >= 700 && width < 1100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile
            ? 20
            : isTablet
            ? 40
            : 80,
        vertical: isMobile ? 50 : 100,
      ),
      color: const Color(0xff020b1b),
      child: isMobile ? _MobileLayout() : _DesktopLayout(isTablet: isTablet),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  final bool isTablet;

  const _DesktopLayout({required this.isTablet});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Image.asset(
              "assets/images/developer_illustration.jpg",
              height: isTablet ? 420 : 560,
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(width: isTablet ? 40 : 80),

        const Expanded(
          flex: 6,
          child: _AboutContent(titleSize: 44, headingSize: 34, textSize: 18),
        ),
      ],
    );
  }
}

class _MobileLayout extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            "assets/images/developer_illustration.jpg",
            height: 250,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        const SizedBox(height: 35),

        const _AboutContent(
          titleSize: 32,
          headingSize: 26,
          textSize: 16,
          mobile: true,
        ),
      ],
    );
  }
}

class _AboutContent extends StatelessWidget {
  final double titleSize;
  final double headingSize;
  final double textSize;
  final bool mobile;

  const _AboutContent({
    required this.titleSize,
    required this.headingSize,
    required this.textSize,
    this.mobile = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: mobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          "About Me",
          style: TextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          textAlign: mobile ? TextAlign.center : TextAlign.left,
        ),

        const SizedBox(height: 10),

        Container(
          width: 100,
          height: 4,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
            ),
          ),
        ),

        const SizedBox(height: 30),

        Text(
          "Passionate Flutter Developer",
          textAlign: mobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: headingSize,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 25),

        Text(
          "I specialize in building high-performance, beautiful, and scalable cross-platform applications using Flutter. I create Android, iOS and Web applications with clean UI, responsive layouts and optimized performance.",
          textAlign: mobile ? TextAlign.center : TextAlign.left,
          style: TextStyle(
            fontSize: textSize,
            color: Colors.white70,
            height: 1.8,
          ),
        ),

        const SizedBox(height: 40),

        mobile
            ? Column(
                children: const [
                  _HoverStatCard(title: "Experience", value: "2+ Years"),
                  SizedBox(height: 15),
                  _HoverStatCard(title: "Projects", value: "10+"),
                  SizedBox(height: 15),
                  _HoverStatCard(
                    title: "Professional",
                    value: "Android, iOS & Web",
                  ),
                  SizedBox(height: 15),
                  _HoverStatCard(
                    title: "Tech Stack",
                    value: "Flutter • Dart • Firebase",
                  ),
                ],
              )
            : Column(
                children: [
                  Row(
                    children: const [
                      Expanded(
                        child: _HoverStatCard(
                          title: "Experience",
                          value: "2+ Years",
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: _HoverStatCard(title: "Projects", value: "10+"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      Expanded(
                        child: _HoverStatCard(
                          title: "Professional",
                          value: "Android, iOS & Web",
                        ),
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: _HoverStatCard(
                          title: "Tech Stack",
                          value: "Flutter • Dart • Firebase",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
      ],
    );
  }
}

class _HoverStatCard extends StatefulWidget {
  final String title;
  final String value;

  const _HoverStatCard({required this.title, required this.value, super.key});

  @override
  State<_HoverStatCard> createState() => _HoverStatCardState();
}

class _HoverStatCardState extends State<_HoverStatCard> {
  bool hovered = false;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.of(context).size.width < 700;

    return MouseRegion(
      onEnter: (_) => setState(() => hovered = true),
      onExit: (_) => setState(() => hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        transform: Matrix4.identity()..scale(hovered ? 1.04 : 1),
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.07),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomRight: Radius.circular(30),
          ),
          border: Border.all(
            color: hovered ? const Color(0xff00E5FF) : Colors.white12,
          ),
          boxShadow: [
            if (hovered)
              BoxShadow(color: Colors.cyan.withOpacity(.25), blurRadius: 18),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(
                color: hovered ? const Color(0xff00E5FF) : Colors.white70,
                fontSize: mobile ? 14 : 16,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.value,
              style: TextStyle(
                color: Colors.white,
                fontSize: mobile ? 20 : 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
