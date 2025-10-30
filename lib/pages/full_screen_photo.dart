import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/functions/delete_from_gallery.dart';
import 'package:flutter_application_1/functions/variabls.dart';

import 'package:flutter_application_1/pages/home.dart';
import 'package:image_picker/image_picker.dart';

class FullScreenPhoto extends StatelessWidget {
  final XFile image;
  const FullScreenPhoto({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(image.name, style: TextStyle(fontSize: 15)),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,

        child: InteractiveViewer(
          child: Image.file(File(image.path), fit: BoxFit.cover),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () {},
              icon: Icon(color: Colors.black, Icons.share),
            ),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: IconButton(
              onPressed: () async {
                await delete(image);

                Navigator.pop(context);
              },
              icon: Icon(color: Colors.black, Icons.delete),
            ),
            label: '',
          ),
        ],
      ),
    );
  }
}
