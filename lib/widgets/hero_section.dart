import 'dart:math';

import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../core/responsive.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Responsive.isMobile(context)
        ? const _MobileHero()
        : const _DesktopHero();
  }
}

class _DesktopHero extends StatefulWidget {
  const _DesktopHero({super.key});

  @override
  State<_DesktopHero> createState() => _DesktopHeroState();
}

class _DesktopHeroState extends State<_DesktopHero>
    with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _rotationController;

  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      duration: const Duration(milliseconds: 1400),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entranceController, curve: Curves.easeOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0.0, 40.0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _entranceController,
            curve: Curves.easeOutCubic,
          ),
        );

    _rotationController = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    )..repeat();

    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: MediaQuery.of(context).size.height - 80,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 60),
      child: Row(
        children: [
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // =============== WELCOME BADGE ===============
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0, 20),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _entranceController,
                            curve: Curves.easeOut,
                          ),
                        ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 22,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: Colors.cyan.withOpacity(0.4),
                          width: 1.2,
                        ),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("👋", style: TextStyle(fontSize: 24)),
                          SizedBox(width: 12),
                          Text(
                            "Welcome to my portfolio",
                            style: TextStyle(
                              fontSize: 16.5,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Hi, I'm
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: const Text(
                      "Hi, I'm",
                      style: TextStyle(
                        fontSize: 40,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Name
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(-40, 0),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _entranceController,
                            curve: const Interval(0.1, 1),
                          ),
                        ),
                    child: ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [
                          Color(0xff00E5FF),
                          Color(0xff2979FF),
                          Color(0xff7B61FF),
                        ],
                      ).createShader(bounds),
                      child: const Text(
                        "Vishal Mishra",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 78,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -1.5,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Animated Roles
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0, 25),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _entranceController,
                            curve: const Interval(0.3, 1),
                          ),
                        ),
                    child: AnimatedTextKit(
                      repeatForever: true,
                      pause: const Duration(milliseconds: 800),
                      displayFullTextOnTap: true,
                      totalRepeatCount: -1,
                      animatedTexts: [
                        TypewriterAnimatedText(
                          "Flutter Developer",
                          speed: const Duration(milliseconds: 65),
                          textStyle: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TypewriterAnimatedText(
                          "Flutter Web Developer",
                          speed: const Duration(milliseconds: 65),
                          textStyle: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TypewriterAnimatedText(
                          "Android App Developer",
                          speed: const Duration(milliseconds: 65),
                          textStyle: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TypewriterAnimatedText(
                          "iOS App Developer",
                          speed: const Duration(milliseconds: 65),
                          textStyle: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TypewriterAnimatedText(
                          "Full-Stack Flutter Developer",
                          speed: const Duration(milliseconds: 65),
                          textStyle: const TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Description
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: const Text(
                    "I craft high-performance, beautiful, and scalable cross-platform applications using Flutter. "
                    "Specializing in pixel-perfect UI/UX, clean architecture, and delightful user experiences across "
                    "Mobile (Android & iOS), Web, and Desktop.",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white60,
                      height: 1.65,
                    ),
                  ),
                ),

                const SizedBox(height: 45),

                // Buttons
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(0, 30),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _entranceController,
                            curve: const Interval(0.55, 1),
                          ),
                        ),
                    child: Row(
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.work_outline, size: 22),
                          label: const Text("View Projects"),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 36,
                              vertical: 22,
                            ),
                            backgroundColor: Colors.cyan,
                            foregroundColor: Colors.black,
                            textStyle: const TextStyle(
                              fontSize: 17.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                            elevation: 8,
                            shadowColor: Colors.cyan.withOpacity(0.4),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        const SizedBox(width: 24),
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.mail_outline, size: 22),
                          label: const Text("Contact Me"),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 36,
                              vertical: 22,
                            ),
                            foregroundColor: Colors.white,
                            textStyle: const TextStyle(
                              fontSize: 17.5,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.5,
                            ),
                            side: const BorderSide(
                              color: Colors.white70,
                              width: 1.8,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 80),

          // Rotating Tech Ring (unchanged)
          Expanded(
            flex: 4,
            child: Center(
              child: SizedBox(
                width: 440,
                height: 440,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedBuilder(
                      animation: _rotationController,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _rotationController.value * 2 * pi * 0.3,
                          child: Container(
                            width: 400,
                            height: 400,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(
                                colors: [
                                  Colors.cyan.withOpacity(0.18),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    ..._buildRotatingTechItems(),
                    AnimatedBuilder(
                      animation: _entranceController,
                      builder: (context, child) {
                        return Transform.scale(
                          scale: 0.9 + 0.1 * _entranceController.value,
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.cyan.withOpacity(0.65),
                                  blurRadius: 80,
                                  spreadRadius: 20,
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              radius: 165,
                              backgroundColor: Colors.cyan,
                              child: CircleAvatar(
                                radius: 155,
                                backgroundColor: const Color(0xff111827),
                                child: const Text(
                                  "VM",
                                  style: TextStyle(
                                    fontSize: 110,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildRotatingTechItems() {
    final techs = [
      {"name": "Flutter", "color": const Color(0xFF0D9EE8), "icon": "🦋"},
      {"name": "Firebase", "color": const Color(0xFFFFCA28), "icon": "🔥"},
      {"name": "GitHub", "color": Colors.white, "icon": "🐙"},
      {"name": "Android", "color": const Color(0xFF3DDC84), "icon": "🤖"},
      {"name": "Dart", "color": const Color(0xFF0175C2), "icon": "🎯"},
      {"name": "GetX", "color": const Color(0xFF8E24AA), "icon": "⚡"},
    ];

    const radius = 195.0;

    return List.generate(techs.length, (index) {
      return AnimatedBuilder(
        animation: _rotationController,
        builder: (context, child) {
          final angle =
              (index * 60) * (pi / 180) + (_rotationController.value * 2 * pi);
          return Transform.translate(
            offset: Offset(radius * cos(angle), radius * sin(angle)),
            child: _TechBadge(
              name: techs[index]["name"] as String,
              color: techs[index]["color"] as Color,
              icon: techs[index]["icon"] as String,
            ),
          );
        },
      );
    });
  }
}

class _TechBadge extends StatelessWidget {
  final String name;
  final Color color;
  final String icon;

  const _TechBadge({
    required this.name,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 78,
      height: 78,
      decoration: BoxDecoration(
        color: const Color(0xff1E2937),
        shape: BoxShape.circle,
        border: Border.all(color: color.withOpacity(0.8), width: 2.8),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.45),
            blurRadius: 15,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(icon, style: const TextStyle(fontSize: 28)),
          const SizedBox(height: 3),
          Text(
            name,
            style: const TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

// Mobile version remains the same
// class _MobileHero extends StatelessWidget {
//   const _MobileHero();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 50),
//       child: Column(
//         children: [
//           Stack(
//             alignment: Alignment.center,
//             children: [
//               Container(
//                 width: 260,
//                 height: 260,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: RadialGradient(
//                     colors: [Colors.cyan.withOpacity(0.3), Colors.transparent],
//                   ),
//                 ),
//               ),
//               CircleAvatar(
//                 radius: 98,
//                 backgroundColor: Colors.cyan,
//                 child: CircleAvatar(
//                   radius: 90,
//                   backgroundColor: const Color(0xff111827),
//                   child: const Text(
//                     "VM",
//                     style: TextStyle(
//                       fontSize: 68,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 40),
//           const Text(
//             "Hi, I'm",
//             style: TextStyle(fontSize: 36, color: Colors.white70),
//           ),
//           ShaderMask(
//             shaderCallback: (bounds) => const LinearGradient(
//               colors: [Color(0xff00E5FF), Color(0xff2979FF)],
//             ).createShader(bounds),
//             child: const Text(
//               "Vishal Mishra",
//               style: TextStyle(
//                 fontSize: 46,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           AnimatedTextKit(
//             repeatForever: true,
//             animatedTexts: [
//               TypewriterAnimatedText(
//                 "Flutter Developer",
//                 textStyle: const TextStyle(fontSize: 24, color: Colors.white),
//               ),
//             ],
//           ),
//           const SizedBox(height: 30),
//           const Text(
//             "Building beautiful Flutter applications.",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 16, color: Colors.white60),
//           ),
//           const SizedBox(height: 40),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton(
//               onPressed: () {},
//               child: const Text("View Projects"),
//             ),
//           ),
//           const SizedBox(height: 16),
//           SizedBox(
//             width: double.infinity,
//             child: OutlinedButton(
//               onPressed: () {},
//               child: const Text("Contact Me"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
class _MobileHero extends StatelessWidget {
  const _MobileHero();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final nameSize = width < 360 ? 34.0 : 42.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
      child: Column(
        children: [
          // Avatar
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [Colors.cyan.withOpacity(.25), Colors.transparent],
                  ),
                ),
              ),
              CircleAvatar(
                radius: 90,
                backgroundColor: Colors.cyan,
                child: CircleAvatar(
                  radius: 84,
                  backgroundColor: const Color(0xff111827),
                  child: const Text(
                    "VM",
                    style: TextStyle(
                      fontSize: 58,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 35),

          // Welcome badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(.08),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.cyan.withOpacity(.4)),
            ),
            child: const Text(
              "👋 Welcome to my portfolio",
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Hi, I'm",
            style: TextStyle(fontSize: 28, color: Colors.white70),
          ),

          const SizedBox(height: 10),

          ShaderMask(
            shaderCallback: (bounds) => const LinearGradient(
              colors: [Color(0xff00E5FF), Color(0xff2979FF), Color(0xff7B61FF)],
            ).createShader(bounds),
            child: Text(
              "Vishal Mishra",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: nameSize,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 20),

          AnimatedTextKit(
            repeatForever: true,
            pause: const Duration(milliseconds: 700),
            animatedTexts: [
              TypewriterAnimatedText(
                "Flutter Developer",
                speed: const Duration(milliseconds: 60),
                textStyle: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TypewriterAnimatedText(
                "Flutter Web Developer",
                speed: const Duration(milliseconds: 60),
                textStyle: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              TypewriterAnimatedText(
                "Android Developer",
                speed: const Duration(milliseconds: 60),
                textStyle: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          const Text(
            "I build beautiful, scalable, and high-performance Flutter applications for Android, iOS, Web and Desktop with clean architecture and pixel-perfect UI.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white60, fontSize: 16, height: 1.7),
          ),

          const SizedBox(height: 40),

          SizedBox(
            width: double.infinity,
            height: 54,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.work_outline),
              label: const Text("View Projects"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyan,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          SizedBox(
            width: double.infinity,
            height: 54,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.mail_outline),
              label: const Text("Contact Me"),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white54),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
