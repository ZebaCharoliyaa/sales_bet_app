import 'package:flutter/material.dart';
import 'package:sales_bet_app/LiveStreamPage.dart';
import 'package:sales_bet_app/LiveStreamScreen.dart';
import 'package:sales_bet_app/ProfileScreen.dart';
import 'package:sales_bet_app/SalesBetsPage.dart';
import 'package:sales_bet_app/TeamProfileScreen.dart';
import 'package:sales_bet_app/TeamScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Different screens for tabs
  final List<Widget> _screens = [
    HomeContent(), // 👈 Your main content
    TeamsScreen(),
    LiveStreamsPage(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),

      body: _screens[_currentIndex], // show active screen

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF221933),
        selectedItemColor: const Color(0xFF5b13ec),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex, // active tab
        onTap: (index) {
          setState(() {
            _currentIndex = index; // change tab
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.groups), label: "Teams"),
          BottomNavigationBarItem(
              icon: Icon(Icons.smart_display), label: "Live"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/// 👉 This is your original Home content (moved in separate widget)
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox(width: 48), // placeholder for centering title
                const Expanded(
                  child: Text(
                    "Sales Bets",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                IconButton(
                  icon:
                      const Icon(Icons.settings, size: 28, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Categories
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        CategoryCard(
                          title: "Sales Challenge",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuC1saYrqhAzAavuE57D_LHjtWDw3lyDmw4PURA-EUyoIhdpueak1rvY_LjJ5F554F4p_05raDW6wCBbBwafr0MQSSDX75gPsL1g0HenBXXafis9Dn77TbxM5ybWw-X8gUYuAouQv02dGxDS0PQ6vZAFq1tIe0ijmavRkbPmrUJG8VZxQ-dUyl0V1nT2M2AlAQyHpvwP7Si_lj9wrzGMRmx2o5PFsPBZKhp2gDZTzcwvg5VZgEIqTpXpM9g8TAiihcxpfmywzWLfowns",
                        ),
                        CategoryCard(
                          title: "Marketing Rush",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuDrMjEZaZ-YYe9YqDVB0GNo6jTmmCeqM6T4Rg7g-uKvAftU2OQFUWSAsWC1Twu3PMntd7HbOtj1VpJbAtE5Mfl5UxG5KvKCc1XHeaMGOOxV7EQFyn4Fdr9L51yY63-PrPY4eJA4xci4_LmtxjKRdPgmsTC3nFk-iBCnJbiMpn3ohwQsFBvP_H-WcmT3Ag3_6uIn2_EHpLnDZd85mJlpadmf44MET3nLAzQfh_PGFMs2eO0hlixA_VMkInjOZqCeEkg-n8uZWkK2tl-8",
                        ),
                        CategoryCard(
                          title: "Product Launch",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuD1VviL0kchVTnAySLE1aPojiwBUb1CkN8m2omf9wG0Fii7sbLc_R17oXAP72-iSKJ8PvXXP3E1XNA8o_KLQutQSCfn7MH_OQX6smxBCp3ZwWjcRQNfSGz0s_5gH5lj1mI6qKKJntiYGZ-qxaURuJJ9HboXfC1VqjUqtwKxfBpd_Qf00Sd4B2zN62bb2Siy7oZ3M-Y_eT_PyPLE1aud1B6hY9gT1e3pDlBYtBZ4J0IYgr4puDQOG0hhZWZDZlvgTuLh1H64SzsqgM8c",
                        ),
                        CategoryCard(
                          title: "Engineer Sprint",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuD3mwbqYvsWhzRC_uRCXin2fKyTWs_atqCulr5ElGQ1Va1eveYrNnfR1Fh_oVETzrhBJFAp_LceGTt8dyFrz8Nv2t2T7XV3QUZ7VvlJRsAIQeLuP5sa9zK1IbQvINoM-YF_qniGP8ySmAKv3cTEDeV_WYmuztd2xpC67OB3jSBokkpeHSX9ltzfUZNdiI7JLISJeqF5164cSRTbH7nVsyY7LZTLXjy2pZRC9AR08BTyU5o0Bs3gGZpuj_5B-9DMMpdC2vGRc0DM487S",
                        ),
                      ],
                    ),
                  ),

                  const SectionTitle(title: "Trending Teams"),
                  SizedBox(
                    height: 160,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        TeamCard(
                          title: "Team Alpha",
                          members: "120 members",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuAg7Gy1a3sn-bV89TIwdI-y0AuNlsuDQ5JsxDshaPxwMvbCk_DiL9XNzNJQkjd_K-LTPQHl1YMVevvqxqeQoHQIDOTPWr9nGcnvDWxi3bB7EDWIzEClX8nlWwOMrdMbKfqHIGdgW1YrnIla8cFunKX1y-5qeSqX1yfocJOVqBPn2Pm9JsRdsw1viD6WPWH5GaHhAPFYiH68ghCWcoRXAIyLU7rTqxnxG2AxS6vwGyahf-0OzRGX7VFL5801AueE2tWRqNYNNSRIj8Y7",
                          isActive: true,
                        ),
                        TeamCard(
                          title: "Team Beta",
                          members: "150 members",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuDo1SVdROczE_ISFARkuWUrQB13QtEnkTNP74W74VNWdxymQYsLFCXGpc97xvj5A7S6WMw2-hTpMP-87Wfn4AL3TUJxRT7FVy1IjXZ4ydeyLGM5x6l0ryVBdq45DuIWRLjKw3VJ6PWcQIrHiGlYNwcbW0H1hq4WAO9DFoCHrGzFITPx0fV-nmjPp_DkLu5QPSlaMBa4c7nVumICnbGOSMza5PBNbs6eKSUbll4dMM6P4uCzQEjsyAyAz7YQNeoA4YoV2vphZN26M2NI",
                        ),
                        TeamCard(
                          title: "Team Gamma",
                          members: "100 members",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuCFxMnYgve-aNhBQwRfaovJr3QSvSuk5QPfF7rw924NCb5GExBChHcDDiu18oR4C34NRM7XF2280prvGFm4jE9MKoWz_iMVx4QXldXdGRNsFs26hnvMhAgRYG9UboE7L2NdLKq4fEA6hw9AB7OhU7Z7Mzap_0oaqN59ASaUz8PTq4IOmpP_6nHVcdIJGRm-UxLVbLdNZm2D4rLSWnqZIedQVZBNmdVEKWk7_0rCI2Pf5BpaNPUxsFJItIovmk7sDr6FrUh3SutZrafR",
                        ),
                      ],
                    ),
                  ),

                  const SectionTitle(title: "Live Events"),
                  SizedBox(
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        EventCard(
                          title: "Q4 Sales Kick-off",
                          subtitle: "Watch Now",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuAJXvJreiyUYrSCNazwYSBspqoRgRryL0FSlO8NitBF43dCCt9FQ6G44DyulANJtD_QDTgM7zE_lQvtmfsVRL8HEfsMhmHeZf_prqkb7qVzvWyJeoJWGNwjw_uD_WLg-79p1SSj-TXaxV8KAmNRNBvbsODK3Nfc8EJkWDIle2Uj8M0aKhbt-bW4l4TpfpmLXuhzyCwFMxFtAcOWR7_4jFhrD4x4BfjV5pq9PlKe1TRMDcJN-7btLGBh-l-RkUXU7Y5CvZGQpbF-TATB",
                          status: "LIVE",
                          statusColor: Colors.red,
                        ),
                        EventCard(
                          title: "Marketing Summit",
                          subtitle: "Starts in 10 min",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuAHoZDXkOK5irZb-Sup8SSXVyt_vFNXEMJ9lmT0UrLN7KlAVdHfzd57sA4AW63_Qyy0Ff8UcKxcmfioupgnp7cLG_It5PKWN34rdnOa-8BOOTdLUzeqXUD2rVFI65G6zBX5SoiStqcCKA1NPCCTqR_FYM1j58WcX_NQTxoa-sSZTDrV39unBzGXZQgWMwSPZx6lZ2DDU85Ho9fU4xQfX3pIeStlS47_WMj7SjwQvZxsV9ypntSqhhrgUMtV2otywDDr8__TWXIwC6lZ",
                          status: "UPCOMING",
                          statusColor: Colors.grey,
                        ),
                        EventCard(
                          title: "Product Demo Day",
                          subtitle: "Starts in 30 min",
                          imageUrl:
                              "https://lh3.googleusercontent.com/aida-public/AB6AXuAHoZDXkOK5irZb-Sup8SSXVyt_vFNXEMJ9lmT0UrLN7KlAVdHfzd57sA4AW63_Qyy0Ff8UcKxcmfioupgnp7cLG_It5PKWN34rdnOa-8BOOTdLUzeqXUD2rVFI65G6zBX5SoiStqcCKA1NPCCTqR_FYM1j58WcX_NQTxoa-sSZTDrV39unBzGXZQgWMwSPZx6lZ2DDU85Ho9fU4xQfX3pIeStlS47_WMj7SjwQvZxsV9ypntSqhhrgUMtV2otywDDr8__TWXIwC6lZ",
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
    );
  }
}

/// Section title widget
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}

/// Category card (square image + text)
class CategoryCard extends StatelessWidget {
  final String title;
  final String imageUrl;

  const CategoryCard({super.key, required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // 👇 Specific screen pe navigate
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => SalesBetsPage()),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 110,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          // mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 3 / 4,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}

/// Team card (circle avatar + name + members)
class TeamCard extends StatelessWidget {
  final String title;
  final String members;
  final String imageUrl;
  final bool isActive;

  const TeamCard({
    super.key,
    required this.title,
    required this.members,
    required this.imageUrl,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: () {
          // 👇 Navigate to specific screen
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TeamProfileScreen(),
            ),
          );
        },
        child: Container(
          width: 105,
          margin: const EdgeInsets.only(right: 16),
          child: Column(
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isActive
                        ? Theme.of(context).primaryColor
                        : Colors.grey.shade700,
                    width: 2,
                  ),
                  image: DecorationImage(
                      image: NetworkImage(imageUrl), fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 8),
              Text(title,
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14)),
              Text(members,
                  style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ));
  }
}

/// Event card (video-style with status)
class EventCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final String? status;
  final Color? statusColor;

  const EventCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    this.status,
    this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // 👇 Navigate to specific screen
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LiveStreamScreen(),
          ),
        );
      },
      child: Container(
        width: 200,
        margin: const EdgeInsets.only(right: 16),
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
                if (status != null)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: (statusColor ?? Colors.black).withOpacity(0.8),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        status!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(title,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
