import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

Future<void> saveCapturedImage(XFile image) async {
  final directory = await getApplicationDocumentsDirectory();

  final folderPath = p.join(directory.path, 'images');
  final folder = Directory(folderPath);

  if (!await folder.exists()) {
    folder.create(recursive: true);
  }
  final fileName = '${DateTime.now().microsecondsSinceEpoch.toString()}.png';
  final imagePath = p.join(folderPath, fileName);

  await image.saveTo(imagePath);
}
