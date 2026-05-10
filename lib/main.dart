import 'package:assignment5/display_card.dart';
import 'package:assignment5/social_button.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 4, 56, 99),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.05,
            vertical: size.height * 0.03,
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: size.width * 0.18,
                backgroundColor: Colors.blue.shade100,
                child: CircleAvatar(
                  radius: size.width * 0.17,
                  backgroundImage: const AssetImage(
                    "assets/profile.jpg",
                  ),
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Text(
                "Pranta Nag",
                style: TextStyle(
                  fontSize: size.width * 0.06,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: size.height * 0.01),
              Text(
                "Flutter Beginner & App Developer",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size.width * 0.030,
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: size.height * 0.02),
              Text(
                "Flutter is my passion and I am learning it to become a skilled Flutter developer. I am excited to explore the world of Flutter and create amazing apps.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: size.width * 0.025,
                  color: Colors.grey.shade700,
                  height: 1.5,
                ),
              ),
              SizedBox(height: size.height * 0.03),
              DisplayCard(
                cardBGColor: Colors.blue.shade50,
                titleTextColor: Colors.black,
                titleText: "Location",
                subTitleText: "Dhaka, Bangladesh",
                iconBoxColor: Colors.blue,
                leadingIcon: Icons.location_on,
              ),
              DisplayCard(
                cardBGColor: Colors.orange.shade50,
                titleTextColor: Colors.black,
                titleText: "Skills",
                subTitleText: "Flutter, Dart, Firebase, Responsive UI",
                skillText: "Flutter Developer",
                iconBoxColor: Colors.orange,
                leadingIcon: Icons.code,
              ),
              DisplayCard(
                cardBGColor: Colors.green.shade50,
                titleTextColor: Colors.black,
                titleText: "Education",
                subTitleText: "Port City International University",
                iconBoxColor: Colors.green,
                leadingIcon: Icons.school,
              ),
              SizedBox(height: size.height * 0.04),
              Container(
                padding: EdgeInsets.symmetric(
                  vertical: size.height * 0.020,
                  horizontal: size.width * 0.05,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: size.height * 0.06,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Connect with Me",
                        style: TextStyle(
                          fontSize: size.width * 0.05,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: size.height * 0.015),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SocialButton(
                            icon: Icons.facebook,
                            label: "Facebook",
                            bgColor: const Color(0xff3b5998),
                          ),
                          SocialButton(
                            icon: Icons.code,
                            label: "GitHub",
                            bgColor: Colors.black87,
                          ),
                          SocialButton(
                            icon: Icons.email,
                            label: "Email",
                            bgColor: Colors.redAccent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ContactRow extends StatelessWidget {
  const ContactRow({
    super.key,
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: size.width * 0.06,
        ),
        SizedBox(width: size.width * 0.03),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: size.width * 0.035,
            ),
          ),
        ),
      ],
    );
  }
}
