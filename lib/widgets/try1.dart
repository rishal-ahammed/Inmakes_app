import 'package:flutter/material.dart';

class ProfileContent extends StatefulWidget {
  const ProfileContent({super.key});

  @override
  State<ProfileContent> createState() => _ProfileContentState();
}

class _ProfileContentState extends State<ProfileContent> {
  bool isNewLeadsOn = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: const BoxDecoration(
        color: Color(0xFFF6F6F6),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: 20),
          // Profile Image
          CircleAvatar(
            radius: 50,
            backgroundColor: const Color(0xFF00C458),
            child: CircleAvatar(
              radius: 47,
              backgroundColor: Colors.grey[200],
              child: const Icon(Icons.person, size: 60, color: Colors.grey),
            ),
          ),

          const SizedBox(height: 14),

          // Name + Email
          const Text(
            "Harry Styles",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          const Text(
            "harrystyles@gmail.com",
            style: TextStyle(color: Colors.black, fontSize: 11),
          ),

          const SizedBox(height: 25),

          // Change Password Option
          Container(
            padding: EdgeInsets.only(left: 10, top: 9, bottom: 9),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 2,
                  offset: Offset(1, 1),
                ),
              ],
            ),
            child: ListTile(
              title: const Text(
                "Change Password",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              subtitle: const Text(
                "Secure your account",
                style: TextStyle(fontSize: 12, color: Color(0xFF8A8A8A)),
              ),
              trailing: const Icon(
                Icons.chevron_right,
                color: Color(0xFF8A8A8A),
              ),
              onTap: () {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) {
                //       return const ChangePassPage();
                //     },
                //   ),
                // );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Logout Button
          SizedBox(
            width: double.infinity,
            height: 60,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF5555),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onPressed: () {
                //
              },
              child: const Text(
                "Logout",
                style: TextStyle(
                  fontSize: 15,
                  // fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- Helper widgets (keep them private here) ---




}
