// import 'package:flutter/material.dart';
// import 'package:universal_html/js.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;
//
// class ContactSection extends StatelessWidget {
//   ContactSection({super.key});
//
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController messageController = TextEditingController();
//
//   Future<void> sendEmail(BuildContext context) async {
//     if (nameController.text.trim().isEmpty ||
//         emailController.text.trim().isEmpty ||
//         messageController.text.trim().isEmpty) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
//       return;
//     }
//
//     try {
//       final response = await http.post(
//         Uri.parse("https://api.emailjs.com/api/v1.0/email/send"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "service_id": "service_h9cl6ve",
//           "template_id": "template_y25me6c",
//           "user_id": "ASjQwNDRlCq4gXnOH",
//           "template_params": {
//             "user_name": nameController.text,
//             "user_email": emailController.text,
//             "message": messageController.text,
//           },
//         }),
//       );
//
//       print("Status: ${response.statusCode}");
//       print("Body: ${response.body}");
//
//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text("Message sent successfully!"),
//             backgroundColor: Colors.green,
//           ),
//         );
//
//         nameController.clear();
//         emailController.clear();
//         messageController.clear();
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Failed: ${response.body}"),
//             backgroundColor: Colors.red,
//           ),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final isMobile = width < 850;
//
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         horizontal: isMobile ? 20 : 80,
//         vertical: 100,
//       ),
//       color: const Color(0xff020b1b),
//       child: Column(
//         children: [
//           const Text(
//             "Contact Me",
//             style: TextStyle(
//               fontSize: 48,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Container(
//             width: 100,
//             height: 4,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(20),
//               gradient: const LinearGradient(
//                 colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
//               ),
//             ),
//           ),
//           const SizedBox(height: 70),
//
//           isMobile
//               ? Column(
//                   children: [
//                     _contactForm(),
//                     const SizedBox(height: 40),
//                     _contactInfo(),
//                   ],
//                 )
//               : Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(flex: 6, child: _contactForm()),
//                     const SizedBox(width: 50),
//                     Expanded(flex: 4, child: _contactInfo()),
//                   ],
//                 ),
//         ],
//       ),
//     );
//   }
//
//   Widget _contactForm() {
//     return Container(
//       padding: const EdgeInsets.all(35),
//       decoration: BoxDecoration(
//         color: const Color(0xff131A2B),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Column(
//         children: [
//           _field(
//             controller: nameController,
//             hint: "Your Name",
//             icon: Icons.person_outline,
//           ),
//           const SizedBox(height: 20),
//           _field(
//             controller: emailController,
//             hint: "Email Address",
//             icon: Icons.email_outlined,
//           ),
//           const SizedBox(height: 20),
//           _field(
//             controller: messageController,
//             icon: Icons.chat_outlined,
//             hint: "Write your message...",
//             maxLines: 5,
//           ),
//           const SizedBox(height: 30),
//
//           SizedBox(
//             width: double.infinity,
//             height: 55,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xff00C6FF),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//               ),
//               onPressed: () {
//                 sendEmail(context as BuildContext);
//               },
//               child: const Text(
//                 "Send Message",
//                 style: TextStyle(
//                   fontSize: 17,
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _contactInfo() {
//     return Container(
//       padding: const EdgeInsets.all(35),
//       decoration: BoxDecoration(
//         color: const Color(0xff131A2B),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Let's Connect",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 30,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 15),
//
//           const Text(
//             "I'm always interested in Flutter development opportunities, freelance projects, and collaborations. Feel free to reach out!",
//             style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 16),
//           ),
//
//           const SizedBox(height: 35),
//
//           const ContactTile(
//             icon: Icons.email_outlined,
//             title: "Email",
//             value: "vishalmishraa3142@gmail.com",
//           ),
//
//           const SizedBox(height: 25),
//
//           const ContactTile(
//             icon: Icons.phone_android,
//             title: "Phone",
//             value: "+91 9708610727",
//           ),
//
//           const SizedBox(height: 25),
//
//           const ContactTile(
//             icon: Icons.location_on_outlined,
//             title: "Location",
//             value: "Patna, Bihar, India",
//           ),
//
//           const SizedBox(height: 40),
//
//           Row(
//             children: [
//               social(Icons.code),
//               const SizedBox(width: 15),
//               social(Icons.work_outline),
//               const SizedBox(width: 15),
//               social(Icons.alternate_email),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget social(IconData icon) {
//     return Container(
//       width: 48,
//       height: 48,
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         color: Color(0xff1D2942),
//       ),
//       child: Icon(icon, color: Color(0xff00E5FF)),
//     );
//   }
//
//   Widget _field({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     int maxLines = 1,
//   }) {
//     return TextField(
//       controller: controller,
//       maxLines: maxLines,
//       style: const TextStyle(color: Colors.white, fontSize: 16),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.grey),
//         alignLabelWithHint: true,
//
//         prefixIcon: maxLines == 1
//             ? Icon(icon, color: Colors.grey)
//             : Padding(
//                 padding: const EdgeInsets.only(
//                   left: 14,
//                   bottom: 100,
//                   right: 10,
//                 ),
//                 child: Icon(icon, color: Colors.grey),
//               ),
//
//         filled: true,
//         fillColor: const Color(0xff1B2640),
//
//         contentPadding: EdgeInsets.symmetric(
//           horizontal: 18,
//           vertical: maxLines == 1 ? 18 : 18,
//         ),
//
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
//
// class ContactTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;
//
//   const ContactTile({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.value,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 55,
//           height: 55,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             color: Color(0xff1D2942),
//           ),
//           child: Icon(icon, color: Color(0xff00E5FF)),
//         ),
//         const SizedBox(width: 18),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(color: Colors.white70, fontSize: 14),
//               ),
//               const SizedBox(height: 5),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 17,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:emailjs/emailjs.dart' as emailjs;
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
//
// class ContactSection extends StatefulWidget {
//   // Changed to StatefulWidget for loading state
//   const ContactSection({super.key});
//
//   @override
//   State<ContactSection> createState() => _ContactSectionState();
// }
//
// class _ContactSectionState extends State<ContactSection> {
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController emailController = TextEditingController();
//   final TextEditingController messageController = TextEditingController();
//
//   bool _isLoading = false;
//
//   Future<void> sendEmail() async {
//     try {
//       await emailjs.send(
//         'service_h9cl6ve',
//         'template_y25me6c',
//         {
//           'user_name': nameController.text,
//           'user_email': emailController.text,
//           'message': messageController.text,
//         },
//         const emailjs.Options(publicKey: 'ASjQwNDRlCq4gXnOH'),
//       );
//       // success
//     } catch (e) {
//       // error
//     }
//   }
//
//   Future<void> sendEmaill() async {
//     if (nameController.text.trim().isEmpty ||
//         emailController.text.trim().isEmpty ||
//         messageController.text.trim().isEmpty) {
//       _showSnackBar("Please fill all fields", Colors.orange);
//       return;
//     }
//
//     setState(() => _isLoading = true);
//
//     try {
//       final response = await http.post(
//         Uri.parse("https://api.emailjs.com/api/v1.0/email/send"),
//         headers: {"Content-Type": "application/json"},
//         body: jsonEncode({
//           "service_id": "service_h9cl6ve",
//           "template_id": "template_y25me6c",
//           "user_id": "ASjQwNDRlCq4gXnOH", // This is your Public Key
//           "template_params": {
//             "user_name": nameController.text.trim(),
//             "user_email": emailController.text.trim(),
//             "message": messageController.text.trim(),
//             // Add more fields if your EmailJS template expects them
//             "from_name": nameController.text.trim(),
//             "to_name": "Vishal", // Optional
//           },
//         }),
//       );
//
//       print("Status: ${response.statusCode}");
//       print("Body: ${response.body}");
//
//       if (response.statusCode == 200) {
//         _showSnackBar("Message sent successfully!", Colors.green);
//         _clearFields();
//       } else {
//         _showSnackBar("Failed to send: ${response.body}", Colors.red);
//       }
//     } catch (e) {
//       _showSnackBar("Error: ${e.toString()}", Colors.red);
//       print("Exception: $e");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
//
//   void _showSnackBar(String message, Color color) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: color,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
//
//   void _clearFields() {
//     nameController.clear();
//     emailController.clear();
//     messageController.clear();
//   }
//
//   @override
//   void dispose() {
//     nameController.dispose();
//     emailController.dispose();
//     messageController.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final isMobile = width < 850;
//
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.symmetric(
//         horizontal: isMobile ? 20 : 80,
//         vertical: 100,
//       ),
//       color: const Color(0xff020b1b),
//       child: Column(
//         children: [
//           const Text(
//             "Contact Me",
//             style: TextStyle(
//               fontSize: 48,
//               fontWeight: FontWeight.bold,
//               color: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 18),
//           Container(
//             width: 100,
//             height: 4,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(20),
//               gradient: const LinearGradient(
//                 colors: [Color(0xff00E5FF), Color(0xff6C63FF)],
//               ),
//             ),
//           ),
//           const SizedBox(height: 70),
//           isMobile
//               ? Column(
//                   children: [
//                     _contactForm(),
//                     const SizedBox(height: 40),
//                     _contactInfo(),
//                   ],
//                 )
//               : Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(flex: 6, child: _contactForm()),
//                     const SizedBox(width: 50),
//                     Expanded(flex: 4, child: _contactInfo()),
//                   ],
//                 ),
//         ],
//       ),
//     );
//   }
//
//   Widget _contactForm() {
//     return Container(
//       padding: const EdgeInsets.all(35),
//       decoration: BoxDecoration(
//         color: const Color(0xff131A2B),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Column(
//         children: [
//           _field(
//             controller: nameController,
//             hint: "Your Name",
//             icon: Icons.person_outline,
//           ),
//           const SizedBox(height: 20),
//           _field(
//             controller: emailController,
//             hint: "Email Address",
//             icon: Icons.email_outlined,
//           ),
//           const SizedBox(height: 20),
//           _field(
//             controller: messageController,
//             hint: "Write your message...",
//             icon: Icons.chat_outlined,
//             maxLines: 5,
//           ),
//           const SizedBox(height: 30),
//           SizedBox(
//             width: double.infinity,
//             height: 55,
//             child: ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xff00C6FF),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(30),
//                 ),
//               ),
//               onPressed: _isLoading ? null : sendEmail,
//               child: _isLoading
//                   ? const CircularProgressIndicator(color: Colors.white)
//                   : const Text(
//                       "Send Message",
//                       style: TextStyle(
//                         fontSize: 17,
//                         color: Colors.white,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // Rest of your widgets (_contactInfo, social, _field, ContactTile) remain the same
//   Widget _contactInfo() {
//     return Container(
//       padding: const EdgeInsets.all(35),
//       decoration: BoxDecoration(
//         color: const Color(0xff131A2B),
//         borderRadius: BorderRadius.circular(28),
//         border: Border.all(color: Colors.white10),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Let's Connect",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: 30,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const SizedBox(height: 15),
//           const Text(
//             "I'm always interested in Flutter development opportunities, freelance projects, and collaborations. Feel free to reach out!",
//             style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 16),
//           ),
//           const SizedBox(height: 35),
//           const ContactTile(
//             icon: Icons.email_outlined,
//             title: "Email",
//             value: "vishalmishraa3142@gmail.com",
//           ),
//           const SizedBox(height: 25),
//           const ContactTile(
//             icon: Icons.phone_android,
//             title: "Phone",
//             value: "+91 9708610727",
//           ),
//           const SizedBox(height: 25),
//           const ContactTile(
//             icon: Icons.location_on_outlined,
//             title: "Location",
//             value: "Patna, Bihar, India",
//           ),
//           const SizedBox(height: 40),
//           Row(
//             children: [
//               social(Icons.code),
//               const SizedBox(width: 15),
//               social(Icons.work_outline),
//               const SizedBox(width: 15),
//               social(Icons.alternate_email),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget social(IconData icon) {
//     return Container(
//       width: 48,
//       height: 48,
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         color: Color(0xff1D2942),
//       ),
//       child: Icon(icon, color: const Color(0xff00E5FF)),
//     );
//   }
//
//   Widget _field({
//     required TextEditingController controller,
//     required String hint,
//     required IconData icon,
//     int maxLines = 1,
//   }) {
//     return TextField(
//       controller: controller,
//       maxLines: maxLines,
//       style: const TextStyle(color: Colors.white, fontSize: 16),
//       decoration: InputDecoration(
//         hintText: hint,
//         hintStyle: const TextStyle(color: Colors.grey),
//         prefixIcon: maxLines == 1
//             ? Icon(icon, color: Colors.grey)
//             : Padding(
//                 padding: const EdgeInsets.only(
//                   left: 14,
//                   bottom: 100,
//                   right: 10,
//                 ),
//                 child: Icon(icon, color: Colors.grey),
//               ),
//         filled: true,
//         fillColor: const Color(0xff1B2640),
//         contentPadding: EdgeInsets.symmetric(
//           horizontal: 18,
//           vertical: maxLines == 1 ? 18 : 18,
//         ),
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(18),
//           borderSide: BorderSide.none,
//         ),
//       ),
//     );
//   }
// }
//
// // ContactTile class remains unchanged
// class ContactTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;
//
//   const ContactTile({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.value,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           width: 55,
//           height: 55,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             color: Color(0xff1D2942),
//           ),
//           child: Icon(icon, color: Color(0xff00E5FF)),
//         ),
//         const SizedBox(width: 18),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(color: Colors.white70, fontSize: 14),
//               ),
//               const SizedBox(height: 5),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 17,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

///

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:emailjs/emailjs.dart' as emailjs;
import 'package:http/http.dart' as http;

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  bool _isLoading = false;

  Future<void> sendEmail() async {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        messageController.text.trim().isEmpty) {
      _showSnackBar("Please fill all fields", Colors.orange);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse("https://api.emailjs.com/api/v1.0/email/send"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "service_id": "service_h9cl6ve",
          "template_id": "template_y25me6c",
          "user_id": "ASjQwNDRlCq4gXnOH",
          "template_params": {
            "user_name": nameController.text.trim(),
            "user_email": emailController.text.trim(),
            "message": messageController.text.trim(),
            "from_name": nameController.text.trim(),
            "reply_to": emailController.text.trim(),
          },
        }),
      );
      _showSnackBar("Message sent successfully! ✅", Colors.green);
      _clearFields();
    } catch (error) {
      String errorMsg = "Failed to send";

      if (error is emailjs.EmailJSResponseStatus) {
        errorMsg = "${error.status}: ${error.text}";
        print("EmailJS Detailed Error: ${error.text}");
      } else {
        errorMsg = error.toString();
      }

      _showSnackBar(errorMsg, Colors.red);
      print("Full Error: $error");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  void _clearFields() {
    nameController.clear();
    emailController.clear();
    messageController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 850;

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
            "Contact Me",
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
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

          isMobile
              ? Column(
                  children: [
                    _contactForm(),
                    const SizedBox(height: 40),
                    _contactInfo(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 6, child: _contactForm()),
                    const SizedBox(width: 50),
                    Expanded(flex: 4, child: _contactInfo()),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _contactForm() {
    return Container(
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: const Color(0xff131A2B),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          _field(
            controller: nameController,
            hint: "Your Name",
            icon: Icons.person_outline,
          ),
          const SizedBox(height: 20),
          _field(
            controller: emailController,
            hint: "Email Address",
            icon: Icons.email_outlined,
          ),
          const SizedBox(height: 20),
          _field(
            controller: messageController,
            hint: "Write your message...",
            icon: Icons.chat_outlined,
            maxLines: 5,
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff00C6FF),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: _isLoading ? null : sendEmail,
              child: _isLoading
                  ? const CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 3,
                    )
                  : const Text(
                      "Send Message",
                      style: TextStyle(
                        fontSize: 17,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  // Keep your existing _contactInfo, social, _field, and ContactTile widgets as they are
  Widget _contactInfo() {
    return Container(
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: const Color(0xff131A2B),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Let's Connect",
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            "I'm always interested in Flutter development opportunities, freelance projects, and collaborations. Feel free to reach out!",
            style: TextStyle(color: Colors.white70, height: 1.8, fontSize: 16),
          ),
          const SizedBox(height: 35),
          const ContactTile(
            icon: Icons.email_outlined,
            title: "Email",
            value: "vishalmishraa3142@gmail.com",
          ),
          const SizedBox(height: 25),
          const ContactTile(
            icon: Icons.phone_android,
            title: "Phone",
            value: "+91 9708610727",
          ),
          const SizedBox(height: 25),
          const ContactTile(
            icon: Icons.location_on_outlined,
            title: "Location",
            value: "Patna, Bihar, India",
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              social(Icons.code),
              const SizedBox(width: 15),
              social(Icons.work_outline),
              const SizedBox(width: 15),
              social(Icons.alternate_email),
            ],
          ),
        ],
      ),
    );
  }

  Widget social(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xff1D2942),
      ),
      child: Icon(icon, color: const Color(0xff00E5FF)),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white, fontSize: 16),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey),
        prefixIcon: maxLines == 1
            ? Icon(icon, color: Colors.grey)
            : Padding(
                padding: const EdgeInsets.only(
                  left: 14,
                  bottom: 100,
                  right: 10,
                ),
                child: Icon(icon, color: Colors.grey),
              ),
        filled: true,
        fillColor: const Color(0xff1B2640),
        contentPadding: EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// ContactTile class (unchanged)
class ContactTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ContactTile({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 55,
          height: 55,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xff1D2942),
          ),
          child: Icon(icon, color: Color(0xff00E5FF)),
        ),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
