import 'package:flutter/material.dart';
import 'package:snapselect/screens/camera_screen.dart';
import 'package:snapselect/screens/gallery_screen.dart';
import 'package:snapselect/screens/main_image_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GalleryScreen(),
      routes: {
        GalleryScreen.routeName: (_) => const GalleryScreen(),
        CameraScreen.routeName: (_) => const CameraScreen(),
        MainImageScreen.routeName: (_) => const MainImageScreen(images: []),
      },
    );
  }
}
