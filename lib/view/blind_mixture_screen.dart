// lib/screens/blind_mixer_screen.dart
import 'package:blind_mixer/view/edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../widget/custom_navigation.dart';

class BlindMixerScreen extends StatefulWidget {
  const BlindMixerScreen({super.key});

  @override
  State<BlindMixerScreen> createState() => _BlindMixerScreenState();
}

class _BlindMixerScreenState extends State<BlindMixerScreen> {
  bool isApplied = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Blind Mixer',
          style: GoogleFonts.onest(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
        backgroundColor: const Color.fromRGBO(255, 250, 250, 1),
        actions: const [
          Row(
            children: [
              SizedBox(
                width: 32,
                height: 32,
                child: Icon(
                  Icons.offline_bolt_outlined,
                  size: 24,
                  color: Color.fromRGBO(94, 16, 83, 1),
                ),
              ),
              SizedBox(width: 12),
              SizedBox(
                width: 32,
                height: 32,
                child: Icon(
                  Icons.notifications_outlined,
                  size: 24,
                  color: Color.fromRGBO(94, 16, 83, 1),
                ),
              ),
            ],
          ),
        ],
      ),
      backgroundColor: const Color.fromRGBO(255, 250, 250, 1),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // Illustration
                    Image.asset(
                      "assets/images/mixer_image.png",
                      width: 240,
                      height: 240,
                    ),

                    const SizedBox(height: 26),

                    Container(
                      height: 1,
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      color: Colors.red.withOpacity(0.1),
                    ),

                    const SizedBox(height: 26),

                    // Title
                    Text(
                      'Upcoming Blind Date',
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.w800,
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Subtitle
                    Text(
                      'Let Mixer surprise you with a match.',
                      style: GoogleFonts.manrope(
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                        color: const Color(0xFF666666),
                      ),
                    ),

                    const SizedBox(height: 28),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color.fromRGBO(255, 253, 253, 1)),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.event_note_outlined,
                            size: 16,
                            color: Color.fromRGBO(94, 16, 83, 1),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'September 28 - 10 PM',
                            style: GoogleFonts.manrope(
                              fontSize: 14.8,
                              fontWeight: FontWeight.w500,
                              color: const Color.fromRGBO(68, 70, 75, 1),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 26),

                    Container(
                      height: 1,
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      color: Colors.red.withOpacity(0.1),
                    ),

                    const SizedBox(
                      height: 68,
                    ),


                    if (isApplied)
                      Column(
                        children: [
                            const SizedBox(
                              height: 98,
                            ),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 17),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(28),
                              border: Border.all(
                                color: const Color.fromRGBO(236, 211, 232, 1),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.check,
                                  size: 20,
                                  color: Color.fromRGBO(94, 16, 83, 1),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Applied for Blind Mixer',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Color.fromRGBO(94, 16, 83, 1),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else
                      // Navigation Pills
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildNavPill('Sign Up'),
                              const SizedBox(width: 5),
                              const Text('•',
                                  style: TextStyle(
                                      color: Color.fromRGBO(94, 16, 83, 1))),
                              const SizedBox(width: 5),
                              _buildNavPill('Smart Match'),
                              const SizedBox(width: 5),
                              const Text('•',
                                  style: TextStyle(
                                      color: Color.fromRGBO(94, 16, 83, 1))),
                              const SizedBox(width: 5),
                              _buildNavPill('Blind Date'),
                            ],
                          ),
                          const SizedBox(height: 24),

                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isApplied = true;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromRGBO(94, 16, 83, 1),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(24),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.article_outlined, size: 20),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Fill out the Form',
                                    style: GoogleFonts.manrope(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                    const SizedBox(height: 35),
                  ],
                ),
              ),
            ),

            // Bottom Navigation
            CustomBottomNavigation(
              onProfilePressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const EditProfileScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavPill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Text(
        text,
        style: GoogleFonts.manrope(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: const Color.fromRGBO(94, 16, 83, 1),
        ),
      ),
    );
  }
}
