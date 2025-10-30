import 'package:flutter/material.dart';
import 'package:flutter_application_1/functions/get_images_from_file.dart';
import 'package:flutter_application_1/functions/pick_image_fromCamera.dart';

import 'package:flutter_application_1/pages/gallery_page.dart';
import 'package:flutter_application_1/utlits/custom_button.dart';

GlobalKey<_HomePageState> homePageKey = GlobalKey<_HomePageState>();

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    loadFromFolder();
  }

  Future<void> loadFromFolder() async {
    await getImagesFromFile().then((_) {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Photo Capture App'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Container(child: Image.asset('assets/images/capture.png')),
            SizedBox(height: 30),
            Column(
              children: [
                CustomButton(
                  buttonName: 'Camera',
                  callFunction: () async => await pickImageFromCamera(),
                ),
                SizedBox(height: 10),
                CustomButton(
                  buttonName: 'Gallery',
                  callFunction: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (BuildContext context) {
                          return const GalleryPage();
                        },
                      ),
                    );
                    await loadFromFolder();
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
