import 'package:flutter/material.dart';
import 'package:sales_bet_app/TeamProfileScreen.dart';

class TeamsScreen extends StatefulWidget {
  const TeamsScreen({super.key});

  @override
  State<TeamsScreen> createState() => _TeamsScreenState();
}

class _TeamsScreenState extends State<TeamsScreen> {
  int _currentIndex = 1; // Default Teams tab selected

  final List<Map<String, String>> teams = [
    {
      "name": "Team Alpha",
      "subtitle": "Sales Team A",
      "rank": "#1",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuAYT2E4G6R_ImTlhjzp52y4PkzE1DYxoXnaRXrqPt3OfMMqH2XgiP2TnxedL-ixULuV4Jv2HjCbN5cHuDGmWR_GVwUP9FkIw40tnFvx58oiyyNhhqPq32MII0ZsiLjU_Kq3a5MuwnoGCu3-uhjzn_RdQ-IViBLOOOtwO93aRtnIk8d3i2_9feCEqPLXyMS4YCTL9fRapYKVaUWPjyMyJdX2smaVWH5x8cZXVpcKkvNEAoXy-kSPe65Re8H21pnxTkGPlSaW-dLdKB9z"
    },
    {
      "name": "Athlete Beta",
      "subtitle": "Athlete B",
      "rank": "#2",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuC63ZF5m9QautZEJDh4EQHAXZtWF4XDH6pw2-eNtO51EXjCCp_JbvDHXHMlipwsaqjekh1K4l4Q0VHOSVzGdwU7COEVpJk7RRfAN8Th_l-_O961Q1l1rKJjbNUNQnd18SKdcjcNOevrXAUo73q8H3rr6n6qdENrXCaWHM513BdXjiD3YiW95qBmmXYhqfST6PyKJNwW8z7fuBQBfST6BEQJtBBspDXuQuAY5picYblyPOaLQ_6amWB_x2B5f18hw0RCexGiQCnQYBIG"
    },
    {
      "name": "Team Gamma",
      "subtitle": "Sales Team C",
      "rank": "#3",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuDPYROyPckClco-v6rSQQVWxIgxHxqiMINqhZ6S33LkTbPt6_vXzfHoHwd7Fnaxr_Wv3rcZUQ8UhB50BhkvVPiwmRsRGQQndUsYyJ4p9ZEj4DGj8uc2FTvrNie-yV1srI_G0Wn97WIILbOVzHobkggtzQdiwGLmXfCqaJvC-0qVyu1DlAl6siqiNsYX7JJgy_AE0jy6MDkIJaSsVpDmsqCh6FDaOcbi7BaqRHnWyAxr4ZVN8XCkLk5inIh4N2GIfi60vuYrNjkGsQnJ"
    },
    {
      "name": "Athlete Delta",
      "subtitle": "Athlete D",
      "rank": "#4",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuA-aElXok0vQM8WRetHPWr5GhnVdbM3ita_SaVOI5SZPCKHU5hzQNA7UlmkSrV6zx0ABdhNmgvesoOPKydQGMV551ByUEdPKp7eI9r4CctBmBEKVW4acWKxf8XxaBkgNdTyJk-klu3eKe8boRw1D_-6A_FNVGo9ll2EM3RABeF0NjZ88M4tobYRIYDsV5FhtgzqllgSCOX9gnBy1OvS8f9ldP7AShHyaPhnxr9xNcPvyAxslYS1RtD4YK_jCVBtApPwCD-kL2iLlIuf"
    },
    {
      "name": "Team Epsilon",
      "subtitle": "Sales Team E",
      "rank": "#5",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuC8ZaZ8bQCDyhLsYgKRjj2rb22qrtZUO0OrzH_yeZ1D908BP9Ah75xhQn_JZJ9GFpbuNJ4tosgsyqKtOq_kIwlk3FxT-BGAuAalLu9vH-SNp1LB54XTiWeDGl9xEqBv9wbSEvIJe1SF1pBJPAk15Zl-zlIG_r3uRLpzousTJ7Nhty2hDENoloUnVImnMzB1zjVlQ4zc4aFcMdQlh4tNZuR9bLrCXJjsaaysByY_bwm6mWd9kq6p496XY-7ZWjSDgKvhGqEkjThj_k_q"
    },
    {
      "name": "Athlete Zeta",
      "subtitle": "Athlete F",
      "rank": "#6",
      "image":
          "https://lh3.googleusercontent.com/aida-public/AB6AXuBONELqDL2pqtslM2unC3MDXyr1hYn7Rbf2j-Z0cN_5HzOqilphxqpckS5_J6Sxbn4OLcJZMwqfGResjLGGxFeinThNgQT4NjR9GtJj_z7DLM880I_OaaAN3ZHL56EnULlSlj0Q5L82CVru9NCUgIyZOVCAC3oTwxdIt35B1Zi93ZLGSlMcZyi6xOHIMjNC4YUo1ZWM_qLXeNXLzT-vSHIwykFFyxAhkpOsSJVkbBykB-BDKF-_zFdDg2Ez-0_-Fy5OjjMewjGO2daI"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),

      // HEADER
      appBar: AppBar(
        backgroundColor: const Color(0xFF171122),
        elevation: 0,
        // leading: IconButton(
        //   icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        //   onPressed: () {},
        // ),
        title: const Text(
          "Teams & Athletes",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),

      // BODY
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search teams or athletes",
                hintStyle: const TextStyle(color: Color(0xFFA492C9)),
                prefixIcon: const Icon(Icons.search, color: Color(0xFFA492C9)),
                filled: true,
                fillColor: const Color(0xFF2F2348),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),

          // Sort Button
          Padding(
            padding: const EdgeInsets.only(right: 16, bottom: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
                label: const Text(
                  "Sort by: Ranking",
                  style: TextStyle(color: Color(0xFFA492C9)),
                ),
              ),
            ),
          ),

          // List
          Expanded(
            child: ListView.builder(
              itemCount: teams.length,
              itemBuilder: (context, index) {
                final team = teams[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => TeamProfileScreen(),
                        ));
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    margin: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(team["image"]!),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                team["name"]!,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                team["subtitle"]!,
                                style: const TextStyle(
                                    color: Color(0xFFA492C9), fontSize: 14),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              "Rank",
                              style: TextStyle(
                                  color: Color(0xFFA492C9), fontSize: 12),
                            ),
                            Text(
                              team["rank"]!,
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
