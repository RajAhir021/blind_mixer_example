// import 'package:blind_mixer/view/edit_profile_screen.dart';
// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(const MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   // This widget is the root of your application.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Flutter Demo',
//       theme: ThemeData(
//
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//         useMaterial3: true,
//       ),
//       home: const EditProfileScreen(),
//     );
//   }
// }
//
//
//


import 'package:blind_mixer/view/blind_mixture_screen.dart';
import 'package:blind_mixer/view/edit_profile_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const BlindMixerApp());
}

class BlindMixerApp extends StatelessWidget {
  const BlindMixerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Blind Mixer',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'SF Pro Display',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const BlindMixerScreen(),
      routes: {
        '/edit-profile': (context) => const EditProfileScreen(),
      },
    );
  }
}