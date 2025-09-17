import 'package:flutter/material.dart';

class TeamProfileScreen extends StatelessWidget {
  const TeamProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF5B13EC);

    return Scaffold(
      backgroundColor: const Color(0xFF171122),
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new,
                        color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      "Team Profile",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -0.015,
                      ),
                    ),
                  ),
                  const SizedBox(width: 40), // space for balance
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // 🔹 Profile Avatar + Info
                    Column(
                      children: [
                        const CircleAvatar(
                          radius: 60,
                          backgroundImage: NetworkImage(
                            "https://lh3.googleusercontent.com/aida-public/AB6AXuAWMuOzFSlPIAJ35VUQR8AZ4NhVR_dKA5Q_-P2D2e8l6hMHLgQn-rOgMZ_mCDbY5eD-EG8pwU1jKvAD3aCursWsLELjhQUhXF8XWu5kbAe4mGxYzASYELvTrtQ5RD2EQmHVeKduTH34ygUYJ1SSJorQqpxzbIOLKEck4ADfZ-aFpDVXY610JReAxA5PMbWBzamRMgFHrn1tNzglFw1THUtP9jKN5OWTOvfoZhSLTgtyxw8u7yF2BtkivExt3tDdv98I1APjjc4FsGQw",
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          "Tech Titans",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "Software Development Team",
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                        const Text(
                          "120K Followers",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(double.infinity, 48),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            "Follow",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 20),

                    // 🔹 Stats Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildStatCard("15", "Wins"),
                        _buildStatCard("8", "Losses"),
                        _buildStatCard("2", "Upcoming"),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // 🔹 Recent Bets
                    _buildSectionTitle("Recent Bets"),
                    _buildListItem(
                      "Project Alpha Completion",
                      "Won",
                      Colors.green,
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuD7LbC_8zORKHKz5TGUruqH1WlkJ4oRYlMwFrH0JRKQ9eMx2OAbauaHpGtghWWP4tXI5pTYauXCxN0_8C8CW8dDVWp93cMIv2BRG0rRJn-T87DbNLXwU5jHhb5eAocXHsF824Fwmv86GYB0YQ1c7pEnvmhjWMOkRqW6Eh55Ejjtpom6MJSI9PtdcrB9tEq5ipvRbo2E7SQkEsuMU1yvInvuL7nBCA-py0K4h-pAspZcBn3kWsrtmJUER1AQ4gtKIzj6v5CPJGZywfjB",
                    ),
                    _buildListItem(
                      "Client Beta Launch",
                      "Lost",
                      Colors.red,
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuDQ0zRItyMnjqt1B8e9mAMfpFMi4sfriZp3oESuYxZCJX0-m_xrL5JYD_8dPiMZqU7z85887JgGlluE2SkMdGS0VzLWoFbesSrx0r49DWvR7xtsV1Ie-BzZ35lel8mdL2pHHmD4fU3519F8_8vKv7_9IBq3qfny28DdjppLlw0t8ufHoyQwwtPuigsh5phaJP9n0pb557q-Wx_5TY-SYTAar_f-LUH5czjOZsJVFBq11xc_oJmuA8OivphkZW0ameSkNF3bzaxl4xjd",
                    ),

                    const SizedBox(height: 24),

                    // 🔹 Live Streams
                    _buildSectionTitle("Live Streams"),
                    SizedBox(
                      height: 150,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _buildLiveCard(
                            "Live Q&A with the Team",
                            "https://lh3.googleusercontent.com/aida-public/AB6AXuBbGuULzv41vdHuqj3fz5MSVR3QWF6expOYhLvtOuUpXqJuvijjhK59Um4IO1xKKA6CbKuwn_Cwjf4YxtE_bebpjlMbJdmyMxF9_HgCeN3xCi0m4chXFIzNVqGy5RPu5BMfqa-PHuKIkHbOu3lFebVtY3lx6Y81U_1gJh7FUBbX1XNrfRBXE_qLvcAdtx4ot-XbPlykdamTUOTk7AQVNURj-rekHSUzjc7LLvmzT_AKPxEQTqtqrgI-CpO4QlzbBFL1lb1oOJVUL1_Q",
                            isLive: true,
                          ),
                          _buildLiveCard(
                            "Team Building Event",
                            "https://lh3.googleusercontent.com/aida-public/AB6AXuBbGuULzv41vdHuqj3fz5MSVR3QWF6expOYhLvtOuUpXqJuvijjhK59Um4IO1xKKA6CbKuwn_Cwjf4YxtE_bebpjlMbJdmyMxF9_HgCeN3xCi0m4chXFIzNVqGy5RPu5BMfqa-PHuKIkHbOu3lFebVtY3lx6Y81U_1gJh7FUBbX1XNrfRBXE_qLvcAdtx4ot-XbPlykdamTUOTk7AQVNURj-rekHSUzjc7LLvmzT_AKPxEQTqtqrgI-CpO4QlzbBFL1lb1oOJVUL1_Q",
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 🔹 Bottom Navigation
    );
  }

  // 🔹 Helper Widget: Stats
  Widget _buildStatCard(String number, String label) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.only(left: 5, right: 5),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              number,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Section Title
  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
            color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  // 🔹 Recent Bets Item
  Widget _buildListItem(
      String title, String status, Color statusColor, String imageUrl) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(imageUrl,
                width: 56, height: 56, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(color: Colors.white, fontSize: 16)),
                Text(status,
                    style: TextStyle(color: statusColor, fontSize: 14)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  // 🔹 Live Card
  Widget _buildLiveCard(String title, String imageUrl, {bool isLive = false}) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(imageUrl,
                    width: double.infinity, height: 120, fit: BoxFit.cover),
              ),
              if (isLive)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.circle, size: 8, color: Colors.white),
                        SizedBox(width: 4),
                        Text(
                          "LIVE",
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                )
            ],
          ),
          const SizedBox(height: 6),
          Text(title,
              style: const TextStyle(color: Colors.white, fontSize: 14)),
        ],
      ),
    );
  }
}
