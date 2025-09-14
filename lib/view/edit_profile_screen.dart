import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      size: 20,
                      color: Color.fromRGBO(41, 45, 50, 1),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      'Edit Profile',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color.fromRGBO(34, 36, 43, 1),
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.remove_red_eye_outlined,
                    size: 24,
                    color: Color.fromRGBO(53, 64, 82, 1),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      final imagePaths = [
                        'assets/images/image_1.jpg',
                        'assets/images/image_2.jpg',
                        'assets/images/image_3.jpg',
                        'assets/images/image_4.jpg',
                        'assets/images/image_5.jpg',
                        'assets/images/image_6.jpg',
                      ];

                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: const Color(0xFFF5F5F5),
                        ),
                        child: index < 6
                            ? Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                imagePaths[index],
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: double.infinity,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: const Color(0xFFF5F5F5),
                                    child: const Icon(
                                      Icons.person,
                                      color: Color(0xFF999999),
                                      size: 40,
                                    ),
                                  );
                                },
                              ),
                            ),
                            if (index == 0)
                              Positioned(
                                top: 8,
                                left: 8,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.9),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text(
                                    'Main',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Color.fromRGBO(94, 16, 83, 1),
                                    ),
                                  ),
                                ),
                              ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: GestureDetector(
                                onTap: () {
                                },
                                child: Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF333333),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.close,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                            : const Icon(
                          Icons.add,
                          color: Color(0xFF999999),
                          size: 32,
                        ),
                      );
                    },
                  ),
                    const SizedBox(height: 32),
                    Text(
                      'Your details',
                      style: GoogleFonts.manrope(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color.fromRGBO(34, 36, 43, 1),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ..._buildProfileOptions(),
                    const SizedBox(height: 32),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 22, horizontal: 17),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: const Color.fromRGBO(236, 211, 232, 1),
                            width: 2),
                        borderRadius: BorderRadius.circular(18),
                        color: const Color.fromRGBO(255, 248, 251, 1)
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'Discover your Perfect Match',
                            style: GoogleFonts.manrope(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: const Color.fromRGBO(34, 36, 43, 1),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Stack(alignment: Alignment.center,
                            children:[
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                  child: ClipOval(
                                    child: Image.asset(
                                      'assets/images/image_9.png',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  ),
                                  Container(
                                    width: 60,
                                    height: 60,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    child: ClipOval(
                                      child: Image.asset(
                                        'assets/images/image_8.png',
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                width: 60,
                                height: 60,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/images/image_7.png',
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    const Color.fromRGBO(94, 16, 83, 1),
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                elevation: 0,
                              ),
                              child: Text(
                                'Take the quiz again',
                                style: GoogleFonts.manrope(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildProfileOptions() {
    final options = [
      {'title': 'About me (Bio)', 'hasValue': true},
      {'title': 'What are you looking for?', 'hasValue': false},
      {'title': 'Gender', 'hasValue': false},
      {'title': 'Birthday (Age)', 'hasValue': false},
      {'title': 'Height', 'hasValue': false},
      {'title': 'Interested in?', 'hasValue': false},
      {'title': 'Sexuality', 'hasValue': false},
      {'title': 'Relationship', 'hasValue': false},
      {'title': 'Ethnicity', 'hasValue': false},
      {'title': 'Kids', 'hasValue': false},
      {'title': 'Drinking', 'hasValue': false},
      {'title': 'Smoking', 'hasValue': false},
      {'title': 'Marijuana', 'hasValue': false},
      {'title': 'Religious Beliefs', 'hasValue': false},
      {'title': 'Political Views', 'hasValue': false},
      {'title': 'Interest and Hobbies', 'hasValue': false},
      {'title': 'Values & Lifestyle', 'hasValue': false},
    ];

    return options.map((option) {
      return Column(
        children: [
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            leading: Icon(
              _getIconForOption(option['title'] as String),
              size: 20,
              color: const Color.fromRGBO(34, 36, 43, 1),
            ),
            title: Text(
              option['title'] as String,
              style: GoogleFonts.manrope(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: const Color.fromRGBO(34, 36, 43, 1),
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Color(0xFF666666),
            ),
            onTap: () {},
          ),
          const Divider(
            color: Color(0xFFE5E5E5),
            thickness: 1,
            height: 1,
          ),
        ],
      );
    }).toList();
  }


  IconData _getIconForOption(String title) {
    switch (title.toLowerCase()) {
      case 'about me (bio)':
        return Icons.person_outline;
      case 'what are you looking for?':
        return Icons.favorite_border;
      case 'gender':
        return Icons.wc;
      case 'birthday (age)':
        return Icons.settings_outlined;
      case 'height':
        return Icons.height;
      case 'interested in?':
        return Icons.favorite_outline;
      case 'sexuality':
        return Icons.wc;
      case 'relationship':
        return Icons.people_outline;
      case 'ethnicity':
        return Icons.public;
      case 'kids':
        return Icons.child_care;
      case 'drinking':
        return Icons.local_bar_outlined;
      case 'smoking':
        return Icons.smoking_rooms_outlined;
      case 'marijuana':
        return Icons.eco_outlined;
      case 'religious beliefs':
        return Icons.temple_hindu_outlined;
      case 'political views':
        return Icons.how_to_vote_outlined;
      case 'interest and hobbies':
        return Icons.star_outline_rounded;
      case 'values & lifestyle':
        return Icons.diamond_outlined;
      default:
        return Icons.info_outline;
    }
  }
}
