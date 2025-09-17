import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sales_bet_app/HomeScreen.dart';
import 'package:sales_bet_app/login_page.dart';

class SalesBetsWelcome extends StatelessWidget {
  const SalesBetsWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF171122),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Top Image Section with Gradient Overlay
          Stack(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      "https://lh3.googleusercontent.com/aida-public/AB6AXuBkcH6fG9mZ6FyHxNUgzVYvhDg0RdKKu5EchK0a8LUe5V4I0mX42RAYWVsjB0hvYskw6jnWP9imw5-MJ2alY9tUc_35D5yrGf6CJElYnsf37W1lg39vghiRc78v-_-rhsqE4TXLABOWZ1XxVPbg7sQ63Rk304gcXp714btSbo8c2EpYOSmDmorM2X95StmgofOJZN1XIFL0zSg6iFmJSGO1ByaWhbpnLWpxEpxgzdt27FWnFo0q8NGcpvYQUZfa-X0b4XxSAoJa3I40",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Container(
                height: 300,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Color(0xFF171122),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Text Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                Text(
                  "Win, But Never Lose",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  "Bet on your team's success in business challenges. Win money or rewards, but never lose your stake.",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.notoSans(
                    color: Colors.grey[300],
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          // Button Section
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF5b13ec),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  shadowColor: Colors.purple.withOpacity(0.3),
                  elevation: 8,
                ),
                onPressed: () {
                  // Handle Get Started button click
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => LoginPage()));
                },
                child: Text(
                  "Get Started",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
