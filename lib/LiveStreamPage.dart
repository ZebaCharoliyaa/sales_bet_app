import 'package:flutter/material.dart';
import 'package:sales_bet_app/LiveStreamScreen.dart';

class LiveStreamsPage extends StatefulWidget {
  const LiveStreamsPage({super.key});

  @override
  State<LiveStreamsPage> createState() => _LiveStreamsPageState();
}

class _LiveStreamsPageState extends State<LiveStreamsPage> {
  int _currentIndex = 2; // Live Streams tab selected

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),

      appBar: AppBar(
        backgroundColor: const Color(0xFF171122),
        elevation: 0,
        title: const Text(
          "Live Streams",
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Search live streams",
                  hintStyle: const TextStyle(color: Color(0xFFA492C9)),
                  filled: true,
                  fillColor: const Color(0xFF2F2348),
                  prefixIcon:
                      const Icon(Icons.search, color: Color(0xFFA492C9)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Live Now section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text("Live Now",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            SizedBox(
              height: 220,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  liveNowCard("Team Alpha's Q3 Sales Kickoff", "Team Alpha",
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuCs-FgrUksIaD8dAWYGb4eaj0FuG3Tkf7-G4ZBIXM75xjCaCDAFLUGsAsDM8R2WO6FZUwinvedKWR0Wo2AeoE_r2gfC2wFTulY9gQzcHIg4-gBTdFRdsLjMOWHS3cutqtfgO79XZOPNH2KViuXiwd_Qbe0QVTEx3O99MKPCDpTTuYUulaWz8aFFtVVTJ9bgMj45Yyi3IPDbFPFOLA0Z24iz4Pj5xQnoB2HHkF6f7cqzOwkZRcO6oRgJCpDZbAoql6B5CAs_HflbstRJ"),
                  liveNowCard("Team Beta's Product Launch", "Team Beta",
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuAFJRP5LnZAPXyYcR1v1Z0VzeY5aCzqpJAgxLa4hOpIxwySb3mLXtOIRFLcOOFQa8ZXKqTjQlEWtW0vd6RTpuWn8AZzIhu7iv045wtXzhEa274EDHuzBi6pmehUO7ZlB9pXIGVnFlbh5BXDsEC4U8LQjJfBpI7Q2vR6NqSebiywiwV71xJukitqOOu6F5qrIGXcfl2U5oi7y72_CWbXioaXZdtMpleVFZEr07odCkyisY7N6U20qiw71Po189e-rdvOzipb1U1Xs7K-"),
                  liveNowCard("Team Gamma's Marketing Review", "Team Gamma",
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuAVCP64daQ292HoZ_dxgjW38XSl4KsP5vXr6emabk80oy9tDkKiB4IAiImGPDVPh7IOneItFusZY-8UpMlwTYrNUozM1QtQu29NsVWoRdhbuFZEgpT4BwptY-iJMm4eLEM3-MF-YvkYzlbQLgyhMMfomjtdIDdEOXPckYxsXzJqHKEjY0LBUq3zSCdsCW4ITBqkmypWI8nbfHfaU8aEvXwPgNXHdKgU3bWn85HQ9Evdkkeg5pIFM0n6BXeK6ssgFudmIKBSVGLGXekg"),
                ],
              ),
            ),

            // Upcoming section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Text("Upcoming",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ),
            upcomingTile(
                "Team Delta's Sales Strategy Session",
                "Starts in 30 minutes",
                "https://lh3.googleusercontent.com/aida-public/AB6AXuDpNmv3TDAFZ8eWK1pwI584dk7s0rnna4tBjp1qVno49PkUUqusisrZYYYhtHSytvwMkHpQr5B3kab4jwiE0vO9wiK0aZx2WKpisQOaQd6-1HtTWygyh511CVybPMwugkJ3XKQRtUv28qV8oOoUL9y3Pi4nK5NxYsD4CxuiNNwjagCRwMw75rq_fO7p3OS9-Fw_NN-KgVCflbSxqQgekmQ8bmXoYk98zx1VpjpIvQF7IFoqFOD1N4MSbKn_SdT66jRHLo3QVlgsggqZ"),
            upcomingTile("Team Epsilon's Customer Success", "Starts in 1 hour",
                "https://lh3.googleusercontent.com/aida-public/AB6AXuAS8obNDoHQpF0L8LNbFPqW4-GBSEhqM1XbslskAHQB6Ig1VWag-sKgv2J6rrPgflR9lx6al_Ub1cYpX8Oph3uFvbbQ_C0W9qPwqkav6XpeKZqEIdM3e_qeLnfPyAv-GsEOqmVqCCpVntI9dEr9PZgPK83gWMapv6GFuvubQjuXw-OK3P2AW-Zv8_xwvKJnVricoB_Wj7ndVabklL5o9_kC7IfMj__fkeGqho4y_CtQpGM2knMbH3FvJbLkhe0OPpZS0W-nF0YvFfC8"),
            upcomingTile("Team Zeta's Product Demo", "Starts in 2 hours",
                "https://lh3.googleusercontent.com/aida-public/AB6AXuA_IrZ6iCT8QqlBm2X5ef5lKVO_7J66tBpuU8WWlaJMJOnclGjMImZRxYkajnPNCsyJyW4QIcwTsZh0JNI9h4rLfVpk2Nq2fGmo7DV5TZcl9nMyBVwTKwv4jdPtxmyAx5R3i6LZXJVzCt5k3wzbvCAOTqpmHQnrHtBMPeZjMLn4d0TTgrqZdCkhaMOR37rzyj1frZD1BxP4LDaOIlWcsAKM4DRO-edsN5hgYBeSj7zWRoriMLCu8fbiJa7ie1qngEmW9p6V4LkH8kts"),
          ],
        ),
      ),

      // Bottom Navigation Bar
    );
  }

  // Live Now card widget
  // Live Now card widget
  Widget liveNowCard(String title, String team, String imageUrl) {
    return InkWell(
      onTap: () {
        // 👇 Example: Navigate to a new page with details
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LiveStreamScreen()),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(right: 12),
        width: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(imageUrl, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: const [
                        Icon(Icons.circle, size: 8, color: Colors.white),
                        SizedBox(width: 4),
                        Text("LIVE",
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                )
              ],
            ),
            const SizedBox(height: 6),
            Text(title,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
            Text(team, style: const TextStyle(color: Color(0xFFA492C9))),
          ],
        ),
      ),
    );
  }

  // Upcoming list item
  Widget upcomingTile(String title, String subtitle, String imageUrl) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child:
            Image.network(imageUrl, width: 100, height: 60, fit: BoxFit.cover),
      ),
      title: Text(title,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.w500)),
      subtitle:
          Text(subtitle, style: const TextStyle(color: Color(0xFFA492C9))),
    );
  }
}
