import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/functions/get_images_from_file.dart';

import 'package:flutter_application_1/functions/variabls.dart';
import 'package:flutter_application_1/pages/full_screen_photo.dart';

String? dropDownSelectedValue;

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  Future<void> refreshGallery() async {
    await getImagesFromFile();
    setState(() {});
  }

  bool _clicked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gallery'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                _clicked = !_clicked;
              });
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
      body: savedImagelist.isEmpty
          ? Center(child: Text('No saved photos'))
          : Stack(
              children: [
                GridView.builder(
                  padding: EdgeInsets.all(10),
                  itemCount: savedImagelist.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    mainAxisSpacing: 2,
                    crossAxisSpacing: 2,
                    crossAxisCount: 2,
                  ),
                  itemBuilder: (BuildContext context, int index) {
                    final imageList = savedImagelist[index];
                    return GestureDetector(
                      onTap: () async {
                        await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (BuildContext context) {
                              return FullScreenPhoto(image: imageList);
                            },
                          ),
                        );
                        await refreshGallery();
                      },
                      child: Container(
                        child: Image.file(
                          File(imageList.path),
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
                if (_clicked == true)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(blurRadius: 4, color: Colors.black),
                        ],
                      ),

                      child: DropdownButton<String>(
                        elevation: 8,
                        borderRadius: BorderRadius.circular(8),
                        hint: const Text('Sort by'),
                        items: const [
                          DropdownMenuItem(
                            value: 'New->Old',
                            child: Text('New->Old'),
                          ),
                          DropdownMenuItem(
                            value: 'Old->New',
                            child: Text('Old->New'),
                          ),
                        ],
                        onChanged: (value) async {
                          setState(() {
                            dropDownSelectedValue = value;
                            _clicked = false;
                          });
                          await refreshGallery();
                        },
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
