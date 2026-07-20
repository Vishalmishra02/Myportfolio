import 'package:flutter/material.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 800;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 100,
      ),
      color: const Color(0xff020b1b),
      child: Column(
        children: [
          const Text(
            "Experience",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: 100,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
              ),
            ),
          ),
          const SizedBox(height: 70),

          const ExperienceCard(
            company: "Kpro Solutions Pvt. Ltd.",
            role: "Flutter Developer",
            duration: "01 Jan 2025 - 05 Jun 2025",
            description:
                "Developed the Nyota mobile application and Flutter Web platform with a fully responsive UI. Implemented REST API integration, Firebase services, state management using GetX, reusable widgets, authentication, and optimized application performance for Android, iOS, and Web.",
          ),

          const SizedBox(height: 40),

          const ExperienceCard(
            company: "Kpro Solutions Pvt. Ltd.",
            role: "Flutter Developer",
            duration: "15 Sep 2025 - Present",
            description:
                "Working on enterprise Flutter applications including Saiman Healthcare, II Scanner, and Ticket On Time. Responsible for developing scalable cross-platform applications with Flutter, integrating REST APIs, Firebase, GetX state management, responsive UI, secure authentication, PDF generation, document scanning, and performance optimization for Android, iOS, and Web platforms.",
          ),
        ],
      ),
    );
  }
}

class ExperienceCard extends StatefulWidget {
  final String company;
  final String role;
  final String duration;
  final String description;

  const ExperienceCard({
    super.key,
    required this.company,
    required this.role,
    required this.duration,
    required this.description,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isMobile)
              SizedBox(
                width: 70,
                child: Column(
                  children: [
                    Container(
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                        color: Color(0xff00E5FF),
                        shape: BoxShape.circle,
                      ),
                    ),
                    Container(
                      width: 3,
                      height: 220,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: const Color(0xff131A2B),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: hover ? const Color(0xff00E5FF) : Colors.white10,
                  ),
                  boxShadow: [
                    if (hover)
                      BoxShadow(
                        color: Colors.cyan.withOpacity(.25),
                        blurRadius: 25,
                        spreadRadius: 2,
                      ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.role,
                      style: const TextStyle(
                        fontSize: 30,
                        color: Color(0xff00E5FF),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.company,
                      style: const TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.duration,
                      style: TextStyle(color: Colors.grey[400], fontSize: 16),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      widget.description,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 17,
                        height: 1.8,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
