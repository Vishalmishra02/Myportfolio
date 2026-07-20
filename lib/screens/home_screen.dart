import 'package:flutter/material.dart';
import '../widgets/about.dart';
import '../widgets/contactscreen.dart';
import '../widgets/experience.dart';
import '../widgets/featured_projects.dart';
import '../widgets/footerscreen.dart';
import '../widgets/hero_section.dart';
import '../widgets/navbar.dart';
import '../widgets/skill_section.dart';

class HomePage extends StatefulWidget {
  // Changed to StatefulWidget
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      endDrawer: PortfolioDrawer(
        scrollController: _scrollController,
      ), // Pass controller
      body: Column(
        children: [
          Navbar(scrollController: _scrollController), // Pass controller
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController, // Important
              child: Column(
                children: const [
                  HeroSection(),
                  AboutSection(),
                  SkillsSection(),
                  ProjectsSection(), // featured_projects.dart
                  ExperienceSection(),
                  ContactSection(),
                  FooterSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
