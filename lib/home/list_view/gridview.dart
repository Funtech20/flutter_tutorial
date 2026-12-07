import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grid View Screen')),
      body:
          //
          // GridView.count(
          //   crossAxisCount: 2,
          //   children: [
          //     MaterialButton(
          //       onPressed: () {
          //         /* Handle click */
          //       },
          //       child: const Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [Icon(Icons.category), Text('Category 1')],
          //       ),
          //     ),
          //     MaterialButton(
          //       onPressed: () {
          //         /* Handle click */
          //       },
          //       child: const Column(
          //         mainAxisAlignment: MainAxisAlignment.center,
          //         children: [Icon(Icons.category), Text('Category 2')],
          //       ),
          //     ),
          //     // Add more categories as needed
          //   ],
          // ),
          Column(
            children: [
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,

                  children: [
                    Card(
                      color: Colors.red,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Image.network(
                            'https://picsum.photos/200?image=25',
                            height: 100,
                            width: 100,
                          ),
                          const Text('Product 1'),
                          const Text('Price: \$100'),
                        ],
                      ),
                    ),
                    Card(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Image.network(
                            'https://picsum.photos/200?image=25',
                            height: 100,
                            width: 100,
                          ),
                          const Text('Product 2'),
                          const Text('Price: \$150'),
                        ],
                      ),
                    ),
                    // Add more product cards as needed
                  ],
                ),
              ),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  children: [
                    Text('Grid View'),
                    Text('Item 2'),
                    Icon(Icons.star),
                    Container(
                      color: Colors.blue,
                      width: 1000,
                      height: 1000,
                      child: Center(child: Text('Item 4')),
                    ),

                    Image.network('https://picsum.photos/200?image=25'),
                    Image.network('https://picsum.photos/200?image=26'),
                    Image.network('https://picsum.photos/200?image=27'),
                    Image.network('https://picsum.photos/200?image=28'),
                    Image.network('https://picsum.photos/200?image=29'),
                    Image.network('https://picsum.photos/200?image=30'),
                    Image.network('https://picsum.photos/200?image=25'),
                    Image.network('https://picsum.photos/200?image=26'),
                    Image.network('https://picsum.photos/200?image=27'),
                    Image.network('https://picsum.photos/200?image=28'),
                    Image.network('https://picsum.photos/200?image=29'),
                    Image.network('https://picsum.photos/200?image=30'),
                    Image.network('https://picsum.photos/200?image=25'),
                    Image.network('https://picsum.photos/200?image=26'),
                    Image.network('https://picsum.photos/200?image=27'),
                    Image.network('https://picsum.photos/200?image=28'),
                    Image.network('https://picsum.photos/200?image=29'),
                    Image.network('https://picsum.photos/200?image=30'),
                    Image.network('https://picsum.photos/200?image=25'),
                    Image.network('https://picsum.photos/200?image=26'),
                    Image.network('https://picsum.photos/200?image=27'),
                    Image.network('https://picsum.photos/200?image=28'),
                    Image.network('https://picsum.photos/200?image=29'),
                    Image.network('https://picsum.photos/200?image=30'),
                    // Add more images as needed
                  ],
                ),
              ),
            ],
          ),
    );
  }
}
