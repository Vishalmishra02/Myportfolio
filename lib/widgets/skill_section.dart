import 'package:flutter/material.dart';

// class SkillsSection extends StatelessWidget {
//   const SkillsSection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 120),
//       decoration: const BoxDecoration(
//         color: Color(0xff020b1b),
//         gradient: LinearGradient(
//           begin: Alignment.topCenter,
//           end: Alignment.bottomCenter,
//           colors: [Color(0xff020b1b), Color(0xff020b1b)],
//         ),
//       ),
//       child: Column(
//         children: [
//           Text(
//             "Skills & Technologies",
//             style: TextStyle(
//               fontSize: 48,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//               letterSpacing: -1,
//               shadows: [
//                 Shadow(
//                   color: Colors.blue.withOpacity(0.3),
//                   blurRadius: 20,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 20),
//           Text(
//             "Crafting beautiful apps with powerful tools",
//             style: TextStyle(
//               fontSize: 18,
//               color: Colors.grey[400],
//               fontWeight: FontWeight.w400,
//             ),
//           ),
//           const SizedBox(height: 100),
//
//           const SizedBox(height: 230, child: MarqueeSkills()),
//         ],
//       ),
//     );
//   }
// }
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isMobile = width < 700;
    final isTablet = width >= 700 && width < 1100;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 60 : 120,
      ),
      decoration: const BoxDecoration(color: Color(0xff020b1b)),
      child: Column(
        children: [
          Text(
            "Skills & Technologies",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isMobile
                  ? 30
                  : isTablet
                  ? 38
                  : 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "Crafting beautiful apps with powerful tools",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: isMobile ? 15 : 18, color: Colors.grey),
          ),

          const SizedBox(height: 60),

          isMobile
              ? const SkillsGrid()
              : SizedBox(
                  height: isTablet ? 190 : 230,
                  child: MarqueeSkills(
                    cardWidth: isTablet ? 230 : 300,
                    cardHeight: isTablet ? 150 : 180,
                  ),
                ),
        ],
      ),
    );
  }
}

// class MarqueeSkills extends StatefulWidget {
//   const MarqueeSkills({super.key});
//
//   @override
//   State<MarqueeSkills> createState() => _MarqueeSkillsState();
// }
class MarqueeSkills extends StatefulWidget {
  final double cardWidth;
  final double cardHeight;

  const MarqueeSkills({
    super.key,
    required this.cardWidth,
    required this.cardHeight,
  });

  @override
  State<MarqueeSkills> createState() => _MarqueeSkillsState();
}

class _MarqueeSkillsState extends State<MarqueeSkills>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isPaused = false;

  final List<Map<String, dynamic>> skills = [
    {"icon": "🎯", "name": "Dart", "color": Colors.cyan},
    {"icon": "🦋", "name": "Flutter", "color": Colors.blue},
    {"icon": "🔥", "name": "Firebase", "color": Colors.orange},
    {"icon": "⚡", "name": "GetX", "color": Colors.purple},
    {"icon": "📱", "name": "Android", "color": Colors.green},
    {"icon": "📡", "name": "REST APIs", "color": Colors.indigo},
    // {"icon": "🎨", "name": "UI/UX", "color": Colors.pink},
    // {"icon": "☁️", "name": "Cloud", "color": Colors.lightBlue},
    // {"icon": "🧪", "name": "Testing", "color": Colors.teal},
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    )..repeat();
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
      if (_isPaused) {
        _controller.stop();
      } else {
        _controller.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: ClipRect(
        child: OverflowBox(
          maxWidth: double.infinity,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(-_controller.value * 1580, 0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ...skills.map((skill) => _buildSkillCard(skill)),
                    ...skills.map((skill) => _buildSkillCard(skill)),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // Widget _buildSkillCard(Map<String, dynamic> skill) {
  //   return GestureDetector(
  //     onTap: _togglePause,
  //     child: Container(
  //       margin: const EdgeInsets.symmetric(horizontal: 16),
  //       width: 300, // Larger width
  //       height: 180, // Larger height
  //       decoration: BoxDecoration(
  //         color: const Color(0xff1E2937),
  //         borderRadius: BorderRadius.circular(28),
  //         border: Border.all(color: Colors.white12),
  //         boxShadow: [
  //           BoxShadow(
  //             color: (skill["color"] as Color).withOpacity(0.3),
  //             blurRadius: 30,
  //             offset: const Offset(0, 12),
  //           ),
  //         ],
  //       ),
  //       child: Material(
  //         color: Colors.transparent,
  //         borderRadius: BorderRadius.circular(28),
  //         child: InkWell(
  //           borderRadius: BorderRadius.circular(28),
  //           onTap: _togglePause,
  //           child: Padding(
  //             padding: const EdgeInsets.all(24),
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 Container(
  //                   padding: const EdgeInsets.all(18),
  //                   decoration: BoxDecoration(
  //                     color: (skill["color"] as Color).withOpacity(0.15),
  //                     shape: BoxShape.circle,
  //                   ),
  //                   child: Text(
  //                     skill["icon"] as String,
  //                     style: const TextStyle(fontSize: 32),
  //                   ),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 Text(
  //                   skill["name"] as String,
  //                   style: const TextStyle(
  //                     fontSize: 19,
  //                     fontWeight: FontWeight.w600,
  //                     color: Colors.white,
  //                   ),
  //                   textAlign: TextAlign.center,
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _buildSkillCard(Map<String, dynamic> skill) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      width: widget.cardWidth,
      height: widget.cardHeight,
      decoration: BoxDecoration(
        color: const Color(0xff1E2937),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white12),
        boxShadow: [
          BoxShadow(
            color: (skill["color"] as Color).withOpacity(.25),
            blurRadius: 18,
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: _togglePause,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              skill["icon"],
              style: TextStyle(fontSize: widget.cardHeight / 5),
            ),
            const SizedBox(height: 15),
            Text(
              skill["name"],
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: widget.cardHeight / 10,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SkillsGrid extends StatelessWidget {
  const SkillsGrid({super.key});

  static const skills = [
    {"icon": "🎯", "name": "Dart", "color": Colors.cyan},
    {"icon": "🦋", "name": "Flutter", "color": Colors.blue},
    {"icon": "🔥", "name": "Firebase", "color": Colors.orange},
    {"icon": "⚡", "name": "GetX", "color": Colors.purple},
    {"icon": "📱", "name": "Android", "color": Colors.green},
    {"icon": "📡", "name": "REST APIs", "color": Colors.indigo},
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 15,
      runSpacing: 15,
      alignment: WrapAlignment.center,
      children: skills.map((skill) {
        return Container(
          width: 150,
          height: 140,
          decoration: BoxDecoration(
            color: const Color(0xff1E2937),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                skill["icon"] as String,
                style: const TextStyle(fontSize: 32),
              ),
              const SizedBox(height: 12),
              Text(
                skill["name"] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
