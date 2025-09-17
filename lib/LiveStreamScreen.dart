import 'package:flutter/material.dart';

class LiveStreamScreen extends StatelessWidget {
  const LiveStreamScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),
      body: Stack(
        children: [
          // Background Image
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://lh3.googleusercontent.com/aida-public/AB6AXuCaSIiGhWb8-_4fo0unUX0dss33q23UjTzfuA3EfgUL60HmbqugwILuFhtuqfKzDkseF2Q_pAGDzpcLwhf14XZnvOzz-WF9AiUZgG_Fi1PCNT4UROmmHSMQG4gLbkat4z_eNTXCMPYSvARKCUGkpnSeUd34XUUnXoaQ-LtkauwSFRBdDqt9jkUoDK3Fv2iWvi_gOq4QJLnlyzfzLkis1niqvOkhwsdeDptws_-qy_UGwgnib6_ihhi4_zCypeaFCCPmoMfI2B05oIgJ",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Dark Overlay
          Container(color: Colors.black.withOpacity(0.3)),

          // Center Play Button
          Center(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white30),
              ),
              child: IconButton(
                icon:
                    const Icon(Icons.play_arrow, size: 50, color: Colors.white),
                onPressed: () {},
              ),
            ),
          ),

          // Top AppBar Overlay
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black54, Colors.transparent],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.transparent,
                        radius: 20,
                        backgroundImage: const NetworkImage(
                          "https://lh3.googleusercontent.com/aida-public/AB6AXuAuEGqnlsmzkpRSVbCJFbZlGgOZS4oHFT1WixWTLnxUl5mh67-i1kKoEjN-v5gEq63x0TwvjkLxBFCBlHpfFuv_eyWyUaT04FQs927DTpZSEcpYaxrY62GgFerpfMI4MuXiNi5X6YZNDA-crgwqnotMV1feTr4qXJr2SrgtEhQYrfStNzJbxuIKVpXlXDWCqkJsYwx_mI3NXyujY2tss26fHnibjnFlJNr10WkBCQBQdXdACn6BdBUe793VBLYviOth-c4tsuqLVuz_",
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Alpha Team",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          Text("Live",
                              style:
                                  TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  )
                ],
              ),
            ),
          ),

          // Bottom Chat & Input
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.45,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black87, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
              child: Column(
                children: [
                  // Chat Messages
                  Expanded(
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(12, 60, 12, 8),
                      children: [
                        _chatMessage(
                          "https://lh3.googleusercontent.com/aida-public/AB6AXuBsUzfCK1FTd0KppVexhol2kUljWLrEpC7XMovdWjVgT1xgBBvgan2lCQjR1aTVdmgE8_JBVI4NFxH82PGD5fpQ4zftxRp3ZZmZ8HWAE-LHXnMgtf10kjKgab-VLmThOvIIKwf93eAPEVKATZJzFsixkFSwv6B01-9iKCb2Ejf6-tj4Aj43TWdjLhc1hUzmUn--H1npoLz7KhfVI-lWj4TAhd-AW0PQnNfnjEQ8HP4H_m4A5GshOq7Xd_Vwxm7U-aM9eeciwRRuU91X",
                          "John D.",
                          "This is an amazing performance!",
                        ),
                        _chatMessage(
                          "https://lh3.googleusercontent.com/aida-public/AB6AXuDXYJTw5YRcSu3R51M4ITuDIzT2H5V2Sql6yg4pQf4ZrG11-g96vmkj0DPE3ElptdX503afIjJ5lkHTtDqZnX_a_btxPqm9vQipXJRbavJVmQYmp6aHXsu2luxWP7LaeiQvqK8yQRqoWZD7owIdfynMvphEhwmpsiXTQA90xvF33gk_dPTkLh75bIt0avoBENJyB5iOER9M5u2y3K4rbDI0PPCRELbK77K1ilTGzMcL-oxQ4F1GC5ufQhSdAjgwLzGA66XgfB1U4Bv2",
                          "Sarah K.",
                          "Go team! You can do it! 🚀",
                        ),
                        _chatMessage(
                          "https://lh3.googleusercontent.com/aida-public/AB6AXuDkLiEAAnHBnRoVTJCBLazDBmAETgFbyxsWCtuWCXF6EcsnzM80MKGf0y8JgDSdwG3WhrQw3BYhT6SKigWyuhgn8JQ1Wy7-D0DMJoyvNymYS1fI3MYALY_I3UPd-iEmYy7H4HDcVcOe1F31Rmy8ChVw0cDAtJh-euZT_1elFiG0wCl9TOVhvix102k5n3j3bOdIxi_HK5AR3gU6etgouPSp1WWZPadW4_VOWKoeXpqLCVBXXCosOUWhRdXg8JEEkghMFTCGroOkzuI9",
                          "Mike R.",
                          "What a play!",
                        ),
                      ],
                    ),
                  ),

                  // Input Bar
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: "Send a message...",
                              hintStyle: const TextStyle(color: Colors.grey),
                              filled: true,
                              fillColor: Colors.black45,
                              contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 10),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide:
                                    const BorderSide(color: Colors.grey),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide:
                                    const BorderSide(color: Colors.grey),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide:
                                    const BorderSide(color: Color(0xFF5B13EC)),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.favorite, color: Colors.white),
                          onPressed: () {},
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                Colors.white.withOpacity(0.2)),
                            shape:
                                MaterialStateProperty.all(const CircleBorder()),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.send, color: Colors.white),
                          onPressed: () {},
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                                const Color(0xFF5B13EC)),
                            shape:
                                MaterialStateProperty.all(const CircleBorder()),
                          ),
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

  // Chat Message Widget
  Widget _chatMessage(String avatarUrl, String name, String message) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(radius: 16, backgroundImage: NetworkImage(avatarUrl)),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name,
                style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                    fontWeight: FontWeight.bold)),
            Text(message,
                style: const TextStyle(color: Colors.white, fontSize: 14)),
          ],
        ),
      ],
    );
  }
}
