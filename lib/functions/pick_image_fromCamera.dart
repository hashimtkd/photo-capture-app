import 'package:flutter_application_1/functions/get_images_from_file.dart';
import 'package:flutter_application_1/functions/save_image.dart';
import 'package:flutter_application_1/functions/variabls.dart';

import 'package:image_picker/image_picker.dart';

Future<void> pickImageFromCamera() async {
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.camera);
  if (pickedFile != null) {
    pickedImage = XFile(pickedFile.path);
    await saveCapturedImage(pickedImage!);
    await getImagesFromFile();
  }
}
