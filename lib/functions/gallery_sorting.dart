import 'dart:io';

import 'package:flutter_application_1/functions/variabls.dart';
import 'package:flutter_application_1/pages/gallery_page.dart';

void sortByDate() async {
  if (dropDownSelectedValue == 'New->Old') {
    savedImagelist.sort((a, b) {
      return File(
        b.path,
      ).lastModifiedSync().compareTo(File(a.path).lastModifiedSync());
    });
  } else if (dropDownSelectedValue == 'Old->New') {
    savedImagelist.sort((a, b) {
      return File(
        a.path,
      ).lastModifiedSync().compareTo(File(b.path).lastModifiedSync());
    });
  }
}
