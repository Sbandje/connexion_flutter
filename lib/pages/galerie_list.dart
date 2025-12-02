import 'package:flutter/material.dart';

class GalerieList extends StatefulWidget {
  const GalerieList({super.key});

  @override
  State<GalerieList> createState() => _GalerieListState();
}

class _GalerieListState extends State<GalerieList> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(113, 68, 137, 255),
      body: Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.7,
          child: SafeArea(
            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.photo_album, size: 80),
                    Text(
                      'Galerie',
                      style: TextStyle(
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                Text(
                  'Bienvenue dans la galerie',
                  style: TextStyle(
                    color: Colors.amber,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 300,
                  width: 300,
                  child: Image.asset(
                    'images/assets/fleur1.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.broken_image,
                                size: 48,
                                color: Colors.grey[700],
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Image introuvable',
                                style: TextStyle(color: Colors.grey[700]),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(
                  height: 300,
                  width: 300,
                  child: Image.network(
                    'https://via.placeholder.com/300',
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(
                  height: 300,
                  width: 300,
                  child: Image.network(
                    'https://via.placeholder.com/300/AAAAAA/FFFFFF?text=Image+2',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
