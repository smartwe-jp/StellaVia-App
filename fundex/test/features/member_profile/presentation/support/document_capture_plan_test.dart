import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/support/document_capture_plan.dart';

void main() {
  for (final type in [
    'drivers_license',
    'my_number',
    'passport',
    'residence_card',
    'other',
  ]) {
    test('$type advances only when a required photo is saved', () {
      final sides = documentSides(type);
      final photos = <DocumentSide, String>{};
      expect(nextDocumentSide(sides, photos), DocumentSide.front);
      photos[DocumentSide.front] = 'front';
      expect(nextDocumentSide(sides, photos), DocumentSide.oblique);
      photos[DocumentSide.front] = 'retake';
      expect(nextDocumentSide(sides, photos), DocumentSide.oblique);
      photos[DocumentSide.oblique] = 'tilt';
      if (type != 'my_number') {
        expect(nextDocumentSide(sides, photos), DocumentSide.back);
        photos[DocumentSide.back] = 'back';
      }
      expect(nextDocumentSide(sides, photos), isNull);
    });
  }
  test('resume fills a gap without asking for completed photos', () {
    final sides = documentSides('drivers_license');
    final photos = {DocumentSide.front: 'front', DocumentSide.back: 'back'};
    expect(nextDocumentSide(sides, photos), DocumentSide.oblique);
    photos[DocumentSide.oblique] = 'tilt';
    expect(nextDocumentSide(sides, photos), isNull);
  });
}
