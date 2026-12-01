import 'dart:typed_data';

import 'package:flutter/material.dart';

class MemoCard extends StatelessWidget {
  final String name;
  final Uint8List image;
  const MemoCard({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {

    return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
                      child: Text(
                            name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                    ),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            clipBehavior: Clip.hardEdge,
                            child: Image.memory(
                              image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image(image: AssetImage('assets/img/no_image_available.png'));
                              },
                            ),
                          ),
                        ),
                  ],
                );
  }
}