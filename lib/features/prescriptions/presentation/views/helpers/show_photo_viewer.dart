import 'package:flutter/material.dart';
import 'package:roshita/features/prescriptions/presentation/views/widgets/photo_viewer.dart';

/// Shows a photo on the whole screen, where it can be zoomed into.
Future<void> showPhotoViewer(BuildContext context, ImageProvider photo) =>
    showDialog<void>(
      context: context,
      builder: (_) => PhotoViewer(photo: photo),
    );
