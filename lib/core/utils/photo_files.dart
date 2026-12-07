/// Pictures the user took or chose, which the device and the browser keep in
/// different ways.
library;

export 'photo_files_web.dart' if (dart.library.io) 'photo_files_io.dart';

/// Whether [path] is the user's own picture, not one bundled with the app.
bool isUserPhoto(String path) => !path.startsWith('assets/');
