import 'package:flutter_application_1/functions/variabls.dart';
import 'package:image_picker/image_picker.dart';

Future<void> pickImageFromGallery() async {
  final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);
  if (pickedFile != null) {
    pickedImage = XFile(pickedFile.path);
  }
}
