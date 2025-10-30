import 'dart:io';

import 'package:flutter_application_1/functions/gallery_sorting.dart';
import 'package:flutter_application_1/functions/variabls.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

Future<void> getImagesFromFile() async {
  final directory = await getApplicationDocumentsDirectory();
  final folderPath = p.join(directory.path, 'images');
  final folder = Directory(folderPath);

  if (await folder.exists()) {
    final fileList = folder.listSync();
    savedImagelist.clear();
    for (var list in fileList) {
      savedImagelist.add(XFile(list.path));
    }
  }
  sortByDate();
}
