import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'login_page.dart'; // Import your login page

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false, // clear all previous routes
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),
      appBar: AppBar(
        backgroundColor: const Color(0xFF171122).withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () => _logout(context),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Avatar
            Column(
              children: [
                Container(
                  height: 120,
                  width: 120,
                  decoration: BoxDecoration(
                    border:
                        Border.all(color: const Color(0xFF5B13EC), width: 4),
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://lh3.googleusercontent.com/aida-public/AB6AXuB0Qolh3PZrsAILjvJZhWzbFlNzfN_pAvUqr3MTAfOWxEOkA44sn7ussPWKIeq10j5oi22l-72H3764zqbolaOP2DHEdQWCTKeTAULKkU1YizrqP82dIu7fu5yK2SSvzaQH5aEad1NtJQSN0JrOHaFYGrP0GFsN2TP_ByQd0-FP8WTRJmGlYHxQEHIKlWO69bLj1Hgx73nSIICFUVMUtBTBVSk45VW-yBTfpQw7MbvuNQ3dRVrWUWo1PQyVr4fgoKk0mPe8J9OcnVr7",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Ethan Carter",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22),
                ),
                const Text(
                  "@ethan.carter",
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
                const Text(
                  "Joined 2021",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Stats Grid
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatCard("\$1,250", "Total Earnings"),
                _buildStatCard("12", "Bets Placed"),
                _buildStatCard("3", "Bets Won"),
              ],
            ),

            const SizedBox(height: 32),

            // Account Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Account",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),

            _buildAccountTile(Icons.credit_card, "Payment Methods"),
            _buildAccountTile(Icons.notifications, "Notifications"),
            _buildAccountTile(Icons.settings, "Settings"),
            _buildAccountTile(Icons.help_outline, "Help & Support"),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String value, String label) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        border:
            Border(bottom: BorderSide(color: Colors.white.withOpacity(0.1))),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF5B13EC).withOpacity(0.3),
          child: Icon(icon, color: const Color(0xFF9c67f2)),
        ),
        title: Text(title,
            style: const TextStyle(color: Colors.white, fontSize: 16)),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}
