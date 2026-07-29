import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver_plus/image_gallery_saver_plus.dart';

class FullScreen extends StatefulWidget {
  final String imageurl;

  const FullScreen({
    super.key,
    required this.imageurl,
  });

  @override
  State<FullScreen> createState() => _FullScreenState();
}

class _FullScreenState extends State<FullScreen> {
  bool isDownloading = false;

  Future<void> downloadImage() async {
    setState(() {
      isDownloading = true;
    });

    try {
      // Download image from Pexels
      final response = await http.get(
        Uri.parse(widget.imageurl),
      );

      if (response.statusCode == 200) {
        // Convert image to bytes
        Uint8List imageBytes = response.bodyBytes;

        // Save image to phone Gallery
        final result = await ImageGallerySaverPlus.saveImage(
          imageBytes,
          quality: 100,
          name: 'pixel_paper_${DateTime.now().millisecondsSinceEpoch}',
        );

        print('Save result: $result');

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Image saved successfully to Gallery!',
            ),
          ),
        );
      } else {
        throw Exception('Failed to download image');
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to save image: $e',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isDownloading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Full-screen image
          Expanded(
            child: Image.network(
              widget.imageurl,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder:
                  (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }

                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
              errorBuilder:
                  (context, error, stackTrace) {
                return const Center(
                  child: Text(
                    'Failed to load image',
                  ),
                );
              },
            ),
          ),

          // Download button
          InkWell(
            onTap: isDownloading
                ? null
                : downloadImage,
            child: Container(
              height: 60,
              width: double.infinity,
              color: Colors.black,
              child: Center(
                child: isDownloading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Download Image',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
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