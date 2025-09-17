import 'package:flutter/material.dart';

class SalesBetsPage extends StatefulWidget {
  const SalesBetsPage({super.key});

  @override
  State<SalesBetsPage> createState() => _SalesBetsPageState();
}

class _SalesBetsPageState extends State<SalesBetsPage> {
  static const primaryColor = Color(0xFF5b13ec);

  double credits = 100; // Default credits

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),
      appBar: AppBar(
        backgroundColor: const Color(0xFF171122),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: const Text(
          "Sales Bets",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Risk-Free Betting Box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF221933),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Color(0xFF443267)),
              ),
              child: const Column(
                children: [
                  Text(
                    "Risk-Free Betting!",
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    "You can't lose what you stake. Bet on your team's success and win big without any risk. Your credits are always safe.",
                    style: TextStyle(color: Color(0xFFA492C9)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Bet on Your Team",
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),

            const SizedBox(height: 12),

            // Team Card
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF221933),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(16),
                        ),
                        child: Image.network(
                          "https://lh3.googleusercontent.com/aida-public/AB6AXuBOjD2BidTJ77tjzuBTsZ2RAcBmyZyY5sdsuFaMOEdOMDtnTo4HqcRZnp6HGz2JHjNkuNpi3E_Kf-Ax4LDkF41ZpLdHdayoj5gB7uA42B9pPLNdNcx-IQbqqenGswXQ_Y4AwiSvJG4uzdlfbnd381UNHfRBYTqpx3_S2-UDngztun4nJtfWT1HjfGqodXpTS6mAv4EZ29BTjlvmtFbmY1IfwLYZ8_KYRS2yioytEwoFSfXKCFiAHNvX-_FDLhkmHdk9_s1-z3lCji1y",
                          height: 160,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        height: 160,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black54, Colors.transparent],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      )
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Sales Team A",
                            style: TextStyle(
                                color: Color(0xFFA492C9),
                                fontSize: 14,
                                fontWeight: FontWeight.w500)),
                        SizedBox(height: 4),
                        Text("Q4 Sales Challenge",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Win up to \$500 in rewards",
                            style: TextStyle(color: Color(0xFFA492C9))),
                      ],
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Credits to Stake (with Slider)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Credits to Stake",
                    style: TextStyle(color: Colors.white, fontSize: 18)),
                Text("${credits.toInt()}",
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold)),
              ],
            ),
            Slider(
              value: credits,
              min: 0,
              max: 500,
              divisions: 50,
              activeColor: primaryColor,
              inactiveColor: const Color(0xFF443267),
              label: "${credits.toInt()}",
              onChanged: (value) {
                setState(() {
                  credits = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Real-Time Progress
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF221933),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Real-Time Progress",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Target: \$500,000",
                          style: TextStyle(color: Color(0xFFA492C9))),
                      Text("\$350,000",
                          style: TextStyle(color: Color(0xFFA492C9))),
                    ],
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.7,
                    minHeight: 12,
                    backgroundColor: Color(0xFF443267),
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("Current Odds: 1.5x",
                          style: TextStyle(color: Colors.greenAccent)),
                      Text("Potential Win: \$750",
                          style: TextStyle(color: Colors.greenAccent)),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),

      // Footer
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Color(0xFF221933),
          border: Border(
            top: BorderSide(color: Color(0xFF2f2348)),
          ),
        ),
        child: ElevatedButton(
          onPressed: () {
            // TODO: Show Win Modal
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 6,
            shadowColor: primaryColor.withOpacity(0.5),
          ),
          child: const Text(
            "Place Bet",
            style: TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
