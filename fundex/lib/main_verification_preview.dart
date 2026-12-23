import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import 'preview/verification_images.dart';
import 'preview/verification_preview.dart';

void main() {
  if (!kDebugMode) throw UnsupportedError('Debug preview only');
  final binding = VerificationBinding();
  const page = String.fromEnvironment('VERIFY_PAGE', defaultValue: 'menu');
  runApp(
    VerificationPreview(
      page: page,
      images: binding.imageCache as VerificationImages,
    ),
  );
}
