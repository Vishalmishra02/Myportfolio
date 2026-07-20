// import 'package:flutter/material.dart';
//
// class Navbar extends StatelessWidget {
//   const Navbar({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bool isMobile = MediaQuery.of(context).size.width < 900;
//
//     return isMobile ? const _MobileNavbar() : const _DesktopNavbar();
//   }
// }
//
// /// ---------------- DESKTOP ----------------
// class _DesktopNavbar extends StatelessWidget {
//   const _DesktopNavbar();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 85,
//       padding: EdgeInsets.symmetric(
//         horizontal: MediaQuery.of(context).size.width > 1200 ? 70 : 20,
//       ),
//       decoration: BoxDecoration(
//         color: const Color(0xff0A1428),
//         border: Border(
//           bottom: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
//         ),
//       ),
//       child: Row(
//         children: [
//           Row(
//             children: const [
//               Text(
//                 "Vishal",
//                 style: TextStyle(
//                   fontSize: 42,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               Text(
//                 ".",
//                 style: TextStyle(
//                   fontSize: 46,
//                   color: Color(0xff00E5FF),
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ],
//           ),
//
//           const Spacer(),
//
//           Row(
//             children: [
//               _navItem("Home"),
//               _navItem("About"),
//               _navItem("Skills"),
//               _navItem("Projects"),
//               _navItem("Experience"),
//               _navItem("Contact"),
//             ],
//           ),
//
//           const Spacer(),
//
//           Row(
//             children: [
//               Container(
//                 decoration: BoxDecoration(
//                   gradient: const LinearGradient(
//                     colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
//                   ),
//                   borderRadius: BorderRadius.circular(50),
//                 ),
//                 child: ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.transparent,
//                     shadowColor: Colors.transparent,
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 35,
//                       vertical: 16,
//                     ),
//                   ),
//                   child: const Text(
//                     "Hire Me",
//                     style: TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//
//               const SizedBox(width: 18),
//
//               OutlinedButton(
//                 onPressed: () {},
//                 child: const Text("Download CV"),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// /// ---------------- MOBILE ----------------
// class _MobileNavbar extends StatelessWidget {
//   const _MobileNavbar();
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: const Color(0xff0A1428),
//       child: SafeArea(
//         child: SizedBox(
//           height: 70,
//           child: Builder(
//             builder: (context) => Row(
//               children: [
//                 const SizedBox(width: 20),
//
//                 const Text(
//                   "Vishal.",
//                   style: TextStyle(
//                     fontSize: 30,
//                     color: Colors.white,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//
//                 const Spacer(),
//
//                 IconButton(
//                   icon: const Icon(Icons.menu, color: Colors.white, size: 32),
//                   onPressed: () {
//                     Scaffold.of(context).openEndDrawer();
//                   },
//                 ),
//
//                 const SizedBox(width: 10),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// Drawer
// class PortfolioDrawer extends StatelessWidget {
//   const PortfolioDrawer({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       backgroundColor: const Color(0xff0A1428),
//       child: SafeArea(
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//
//             const Text(
//               "Vishal.",
//               style: TextStyle(
//                 fontSize: 32,
//                 color: Colors.white,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             _drawerItem(Icons.home, "Home"),
//             _drawerItem(Icons.person, "About"),
//             _drawerItem(Icons.code, "Skills"),
//             _drawerItem(Icons.work, "Projects"),
//             _drawerItem(Icons.business_center, "Experience"),
//             _drawerItem(Icons.mail, "Contact"),
//
//             const Spacer(),
//
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: ElevatedButton(
//                 onPressed: () {},
//                 child: const Text("Hire Me"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _drawerItem(IconData icon, String title) {
//     return ListTile(
//       leading: Icon(icon, color: Colors.white),
//       title: Text(title, style: const TextStyle(color: Colors.white)),
//       onTap: () {},
//     );
//   }
// }
//
// Widget _navItem(String title) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(horizontal: 10),
//     child: Text(
//       title,
//       style: const TextStyle(color: Colors.white, fontSize: 17),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:universal_html/html.dart' as html;
import 'package:universal_html/js.dart';

class Navbar extends StatelessWidget {
  final ScrollController scrollController; // ← Added

  const Navbar({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = MediaQuery.of(context).size.width < 900;
    return isMobile
        ? _MobileNavbar(scrollController: scrollController)
        : _DesktopNavbar(scrollController: scrollController);
  }
}

/// ==================== DESKTOP ====================
class _DesktopNavbar extends StatelessWidget {
  final ScrollController scrollController;

  const _DesktopNavbar({super.key, required this.scrollController});

  void _scrollTo(double offset) {
    scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _downloadCV(BuildContext context) {
    const String fileId =
        "1rrcdByJCuHNdC-zXUrFZKLCQuvbHh0nm"; // ← Yahan sirf File ID daalo

    const String cvUrl =
        "https://drive.google.com/uc?export=download&id=$fileId";

    final html.AnchorElement anchor = html.AnchorElement(href: cvUrl)
      ..setAttribute("download", "Vishal_Mishra_CV.pdf")
      ..style.display = "none";

    html.document.body!.append(anchor);
    anchor.click();
    anchor.remove();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("CV Downloaded Successfully! ✅"),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85,
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width > 1200 ? 70 : 20,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff0A1428),
        border: Border(
          bottom: BorderSide(color: Colors.white.withOpacity(0.08), width: 1),
        ),
      ),
      child: Row(
        children: [
          Row(
            children: const [
              Text(
                "Vishal",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              Text(
                ".",
                style: TextStyle(
                  fontSize: 46,
                  color: Color(0xff00E5FF),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const Spacer(),

          Row(
            children: [
              _navItem("Home", 0),
              _navItem("About", 650),
              _navItem("Skills", 1350),
              _navItem("Projects", 2100),
              _navItem("Experience", 2900),
              _navItem("Contact", 3800),
            ],
          ),

          const Spacer(),

          Row(
            children: [
              // Hire Me Button
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
                  ),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: ElevatedButton(
                  onPressed: () => _scrollTo(3800),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 35,
                      vertical: 16,
                    ),
                  ),
                  child: const Text(
                    "Hire Me",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(width: 18),

              // Download CV Button
              OutlinedButton(
                onPressed: () => _downloadCV(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xff00E5FF)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                ),
                child: const Text(
                  "Download CV",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _navItem(String title, double offset) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TextButton(
        onPressed: () => _scrollTo(offset),
        child: Text(
          title,
          style: const TextStyle(color: Colors.white, fontSize: 17),
        ),
      ),
    );
  }
}

/// ==================== MOBILE ====================
class _MobileNavbar extends StatelessWidget {
  final ScrollController scrollController;

  const _MobileNavbar({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xff0A1428),
      child: SafeArea(
        child: SizedBox(
          height: 70,
          child: Builder(
            builder: (context) => Row(
              children: [
                const SizedBox(width: 20),
                const Text(
                  "Vishal.",
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.menu, color: Colors.white, size: 32),
                  onPressed: () => Scaffold.of(context).openEndDrawer(),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// ==================== DRAWER ====================
class PortfolioDrawer extends StatelessWidget {
  final ScrollController scrollController;

  const PortfolioDrawer({super.key, required this.scrollController});

  void _scrollTo(double offset, BuildContext context) {
    Navigator.pop(context); // Close drawer
    scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xff0A1428),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Vishal.",
              style: TextStyle(
                fontSize: 32,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            _drawerItem(Icons.home, "Home", 0),
            _drawerItem(Icons.person, "About", 650),
            _drawerItem(Icons.code, "Skills", 1350),
            _drawerItem(Icons.work, "Projects", 2100),
            _drawerItem(Icons.business_center, "Experience", 2900),
            _drawerItem(Icons.mail, "Contact", 3800),

            const Spacer(),

            Padding(
              padding: const EdgeInsets.all(20),
              child: ElevatedButton(
                onPressed: () {}, // Hire Me button
                child: const Text("Hire Me"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title, double offset) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: () => _scrollTo(offset, context as BuildContext),
    );
  }
}
