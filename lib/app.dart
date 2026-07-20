// // import 'package:flutter/material.dart';
// // import 'package:web_portfolio/screens/home_screen.dart';
// //
// // import 'core/color.dart';
// //
// // class PortfolioApp extends StatelessWidget {
// //   const PortfolioApp({super.key});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       debugShowCheckedModeBanner: false,
// //       title: 'Portfolio',
// //       theme: ThemeData(
// //         scaffoldBackgroundColor: AppColors.background,
// //         useMaterial3: true,
// //       ),
// //       home: const HomePage(),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:web_portfolio/screens/home_screen.dart';
//
// // Import all your screens here
// import 'package:web_portfolio/widgets/about.dart';
// import 'package:web_portfolio/widgets/contactscreen.dart';
// import 'package:web_portfolio/widgets/experience.dart';
// import 'package:web_portfolio/widgets/featured_projects.dart';
// import 'package:web_portfolio/widgets/skill_section.dart';
//
// import 'core/color.dart';
//
// class PortfolioApp extends StatelessWidget {
//   const PortfolioApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       title: 'Vishal Mishra | Portfolio',
//       theme: ThemeData(
//         scaffoldBackgroundColor: AppColors.background,
//         useMaterial3: true,
//       ),
//       initialRoute: '/', // Starting route
//       routes: {
//         '/': (context) => const HomePage(),
//         '/about': (context) => const AboutSection(),
//         '/skills': (context) => const SkillsSection(),
//         '/projects': (context) => const ProjectsSection(),
//         '/experience': (context) => const ExperienceSection(),
//         '/contact': (context) => const ContactSection(),
//       },
//     );
//   }
// }
