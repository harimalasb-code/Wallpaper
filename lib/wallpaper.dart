import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'fullscreen.dart';

class Wallpaper extends StatefulWidget {
  const Wallpaper({super.key});

  @override
  State<Wallpaper> createState() => _WallpaperState();
}

class _WallpaperState extends State<Wallpaper> {
  List images = [];
  int page = 1;

  @override
  void initState() {
    super.initState();
    fetchapi();
  }

  // Fetch images from Pexels API
  Future<void> fetchapi() async {
    final response = await http.get(
      Uri.parse(
        'https://api.pexels.com/v1/curated?per_page=80',
      ),
      headers: {
        'Authorization': 'YOUR_KEY',
      },
    );

    if (response.statusCode == 200) {
      final Map result = jsonDecode(response.body);

      setState(() {
        images = result['photos'];
      });
    } else {
      print('Failed to load images');
      print('Status code: ${response.statusCode}');
    }
  }

  // Load more images
  Future<void> loadmore() async {
    setState(() {
      page = page + 1;
    });

    String url =
        'https://api.pexels.com/v1/curated?per_page=80&page=$page';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'YOUR_KEY',
      },
    );

    if (response.statusCode == 200) {
      final Map result = jsonDecode(response.body);

      setState(() {
        images.addAll(result['photos']);
      });
    } else {
      print('Failed to load more images');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Image Grid
          Expanded(
            child: GridView.builder(
              itemCount: images.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
                childAspectRatio: 2 / 3,
              ),
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FullScreen(
                          imageurl: images[index]['src']['large2x'],
                        ),
                      ),
                    );
                  },
                  child: Container(
                    color: Colors.white,
                    child: Image.network(
                      images[index]['src']['tiny'],
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
            ),
          ),

          // Load More Button
          InkWell(
            onTap: () {
              loadmore();
            },
            child: Container(
              height: 60,
              width: double.infinity,
              color: Colors.black,
              child: const Center(
                child: Text(
                  'Load More',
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