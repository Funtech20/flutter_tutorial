import 'package:flutter/material.dart';

class GridViewBuilderScreen extends StatefulWidget {
  const GridViewBuilderScreen({super.key});

  @override
  State<GridViewBuilderScreen> createState() => _GridViewBuilderScreenState();
}

class _GridViewBuilderScreenState extends State<GridViewBuilderScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grid View Builder Screen')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: images.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ),
              itemBuilder: (context, index) {
                return images[index];
              },
            ),
            const SizedBox(height: 20),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
              ), // Number of columns
              itemCount: 9,
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: Center(
                    child: index % 2 == 0 ? const Text('X') : const Text('O'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Image> images = [
    Image.network('https://picsum.photos/200?image=25'),
    Image.network('https://picsum.photos/200?image=26'),
    Image.network('https://picsum.photos/200?image=27'),
    Image.network('https://picsum.photos/200?image=28'),
    Image.network('https://picsum.photos/200?image=29'),
    Image.network('https://picsum.photos/200?image=30'),
    Image.network('https://picsum.photos/200?image=31'),
    Image.network('https://picsum.photos/200?image=32'),
    Image.network('https://picsum.photos/200?image=33'),
    Image.network('https://picsum.photos/200?image=34'),
    Image.network('https://picsum.photos/200?image=35'),
    Image.network('https://picsum.photos/200?image=36'),
    Image.network('https://picsum.photos/200?image=37'),
    Image.network('https://picsum.photos/200?image=38'),
    Image.network('https://picsum.photos/200?image=39'),
    Image.network('https://picsum.photos/200?image=40'),
    Image.network('https://picsum.photos/200?image=41'),
    Image.network('https://picsum.photos/200?image=42'),
    Image.network('https://picsum.photos/200?image=43'),
    Image.network('https://picsum.photos/200?image=44'),
    Image.network('https://picsum.photos/200?image=45'),
    Image.network('https://picsum.photos/200?image=46'),
    Image.network('https://picsum.photos/200?image=47'),
    Image.network('https://picsum.photos/200?image=48'),
    Image.network('https://picsum.photos/200?image=49'),
    Image.network('https://picsum.photos/200?image=50'),
    Image.network('https://picsum.photos/200?image=51'),
    Image.network('https://picsum.photos/200?image=52'),
    Image.network('https://picsum.photos/200?image=53'),
    Image.network('https://picsum.photos/200?image=54'),
  ];
}
