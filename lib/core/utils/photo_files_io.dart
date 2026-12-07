import 'dart:io';

import 'package:flutter/painting.dart';

/// A picture saved on the device.
ImageProvider localPhotoProvider(String path) => FileImage(File(path));

/// Deletes the file at [path], if it is still there.
Future<void> deleteLocalFile(String path) async {
  final file = File(path);
  if (await file.exists()) await file.delete();
}
