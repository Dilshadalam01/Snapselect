import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:snapselect/screens/camera_screen.dart';
import 'package:snapselect/screens/main_image_screen.dart';
import 'package:snapselect/widgets/app_header.dart';

class GalleryScreen extends StatefulWidget {
  static const String routeName = '/gallery_screen';

  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final _picker = ImagePicker();
  final int _maxSelection = 5;

  List<XFile> _allImages = [];
  final List<XFile> _selectedImages = [];

  void _onConfirm() {
    if (_selectedImages.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MainImageScreen(images: _selectedImages),
      ),
    );
  }

  Future<void> _loadInitialImages() async {
    final images = await _picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      setState(() {
        _allImages = images;
        _selectedImages
          ..clear()
          ..add(images.first);
      });
    }
  }

  void _toggleSelection(XFile image) {
    setState(() {
      final already = _selectedImages.any((e) => e.path == image.path);
      if (already) {
        _selectedImages.removeWhere((e) => e.path == image.path);
      } else if (_selectedImages.length < _maxSelection) {
        _selectedImages.insert(0, image);
      }
    });
  }

  Future<void> _openCamera() async {
    final result =
        await Navigator.pushNamed(context, CameraScreen.routeName) as XFile?;
    if (result != null) {
      setState(() {
        _allImages.insert(0, result);
        if (_selectedImages.length < _maxSelection) {
          _selectedImages.insert(0, result);
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadInitialImages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            AppHeader(
              title: 'Select Photos',
              onClose: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('You are at the home screen')),
                );
              },
              trailing: TextButton(
                onPressed: _selectedImages.isEmpty ? null : _onConfirm,
                child: Text(
                  'Confirm (${_selectedImages.length}/$_maxSelection)',
                ),
              ),
            ),
            if (_selectedImages.isNotEmpty)
              SizedBox(
                height: 250,
                width: 350,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 1),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.01),
                          blurRadius: 10,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: MainImageScreen(
                        images: _selectedImages,
                        showHeader: false,
                      ),
                    ),
                  ),
                ),
              ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Row(
                    children: const [
                      Text(
                        "Recent",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.image_outlined),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: GridView.builder(
                    padding: EdgeInsets.zero,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 0,
                      mainAxisSpacing: 0,
                    ),
                    itemCount: _allImages.length + 1,
                    itemBuilder: (_, index) {
                      if (index == 0) {
                        return GestureDetector(
                          onTap: _openCamera,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(0),
                              border: Border.all(color: Colors.black12, width: 0.5),
                            ),
                            child: const Center(
                              child: Icon(Icons.camera_alt_outlined, size: 32),
                            ),
                          ),
                        );
                      }

                      final img = _allImages[index - 1];
                      final selected = _selectedImages.any((e) => e.path == img.path);

                      return GestureDetector(
                        onTap: () => _toggleSelection(img),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.file(File(img.path), fit: BoxFit.cover),
                            if (selected)
                              const Align(
                                alignment: Alignment.topRight,
                                child: Icon(Icons.check_circle, color: Colors.green),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}
