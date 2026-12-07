import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

/// The writing direction of [text] itself, for content such as chat messages
/// whose language can differ from the language of the app.
TextDirection textDirectionOf(String text) =>
    Bidi.detectRtlDirectionality(text) ? TextDirection.rtl : TextDirection.ltr;
