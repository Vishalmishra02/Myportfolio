import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 700;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: 80,
      ),
      color: const Color(0xff020b1b),
      child: Column(
        children: [
          const Text(
            "Featured Projects",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: 80,
            height: 4,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
              ),
            ),
          ),
          const SizedBox(height: 70),

          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: const [
              ProjectCard(
                icon: "🏥",
                title: "Saiman Healthcare",
                tech: "Flutter • GetX • REST APIs • Firebase",
                description:
                    "Healthcare management application for patient assessment, attendance, profile management and secure authentication.",
              ),
              ProjectCard(
                icon: "💌",
                title: "Nyota",
                tech: "Flutter Web • Firebase • Responsive UI",
                description:
                    "Digital invitation platform for creating and sharing beautiful event invitations with a modern responsive interface.",
              ),
              ProjectCard(
                icon: "🎫",
                title: "Ticket On Time",
                tech: "Flutter • REST APIs • GetX",
                description:
                    "Ticket booking application with real-time booking management, secure login and booking history.",
              ),
              ProjectCard(
                icon: "📄",
                title: "II Scanner",
                tech: "Flutter • Camera • PDF",
                description:
                    "Smart document scanner with PDF generation, image enhancement and easy document sharing.",
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final String icon;
  final String title;
  final String tech;
  final String description;

  const ProjectCard({
    super.key,
    required this.icon,
    required this.title,
    required this.tech,
    required this.description,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool hover = false;

  @override
  Widget build(BuildContext context) {
    final mobile = MediaQuery.of(context).size.width < 700;

    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() => hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 320),
        width: mobile ? double.infinity : 360,
        constraints: const BoxConstraints(maxWidth: 260),
        padding: const EdgeInsets.all(28),
        transform: Matrix4.identity()..translate(0.0, hover ? -8.0 : 0.0),
        decoration: BoxDecoration(
          color: const Color(0xff131A2B),
          borderRadius: BorderRadius.circular(24),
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
            Text(widget.icon, style: const TextStyle(fontSize: 42)),
            const SizedBox(height: 22),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              widget.tech,
              style: const TextStyle(fontSize: 15, color: Color(0xff00E5FF)),
            ),
            const SizedBox(height: 18),
            Text(
              widget.description,
              style: const TextStyle(
                color: Colors.white70,
                height: 1.7,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 35),
            Align(
              alignment: Alignment.bottomRight,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 58,
                height: 58,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
                  ),
                ),
                child: const Icon(Icons.arrow_forward, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
