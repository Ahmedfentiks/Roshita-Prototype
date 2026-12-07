import 'package:flutter/painting.dart';

/// In a browser, a picked picture is a `blob:` address held in memory.
ImageProvider localPhotoProvider(String path) => NetworkImage(path);

/// The browser holds picked pictures itself, so there is no file to delete.
Future<void> deleteLocalFile(String path) async {}
