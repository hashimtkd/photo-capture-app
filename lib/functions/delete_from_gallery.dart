import 'dart:io';

import 'package:image_picker/image_picker.dart';

Future<void> delete(XFile image) async {
  final file = File(image.path);
  if (await file.exists()) {
    await file.delete();
  }
}
