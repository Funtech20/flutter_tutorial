import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CachedImage extends StatefulWidget {
  const CachedImage({super.key});

  @override
  State<CachedImage> createState() => _CachedImageState();
}

class _CachedImageState extends State<CachedImage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cached Image Example')),
      body: Padding(
        padding: const EdgeInsets.all(28.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                'Google Fonts Example',
                style: GoogleFonts.ribeyeMarrow(
                  fontSize: 50,
                  fontWeight: FontWeight.w500,
                ),
              ),

              Text(
                'Local Font 1 Example',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Piecah',
                ),
              ),
              Text(
                'Local Font 2 Example',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Bolgek',
                ),
              ),
              Image.network(
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBB4LQTn0vRq4ydPLp-uTj_lEUHOHYWUU18JlCq5KuMw&s=10',
              ),
              SizedBox(height: 20),
              Center(
                child: CachedNetworkImage(
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBB4LQTn0vRq4ydPLp-uTj_lEUHOHYWUU18JlCq5KuMw&s=10',
                  //   placeholder: CircularProgressIndicator(),
                  fadeInDuration: const Duration(seconds: 10),
                  height: 100.00,
                  width: 100.00,
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.error, color: Colors.red, size: 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
