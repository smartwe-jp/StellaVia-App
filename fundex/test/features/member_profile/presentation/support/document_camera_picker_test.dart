import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fundex/features/member_profile/presentation/support/profile_document_image_picker.dart';
import 'package:image_picker/image_picker.dart';

class _SystemPicker extends ImagePicker {
  final calls = <(ImageSource, CameraDevice, int?, double?)>[];

  @override
  Future<XFile?> pickImage({
    required ImageSource source,
    double? maxWidth,
    double? maxHeight,
    int? imageQuality,
    CameraDevice preferredCameraDevice = CameraDevice.rear,
    bool requestFullMetadata = true,
  }) async {
    calls.add((source, preferredCameraDevice, imageQuality, maxWidth));
    return null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('flutter.baseflow.com/permissions/methods');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late _SystemPicker system;
  late DeviceProfileDocumentImagePicker picker;
  const camera = ProfileDocumentImageSource.camera;
  setUp(() {
    system = _SystemPicker();
    picker = DeviceProfileDocumentImagePicker(system);
    messenger.setMockMethodCallHandler(channel, (_) async => 1);
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('canceling document capture never opens the system camera', () async {
    var calls = 0;
    final result = await picker.pick(
      camera,
      documentCamera: () async {
        calls++;
        return null;
      },
    );
    expect(calls, 1);
    expect(result.status, ProfileDocumentImagePickStatus.canceled);
    expect(system.calls, isEmpty);
  });

  test('explicit fallback keeps the rear camera settings', () async {
    await picker.pick(
      camera,
      documentCamera: () async => (path: null, useSystemCamera: true),
    );
    expect(system.calls, [(ImageSource.camera, CameraDevice.rear, 88, 1800.0)]);
  });

  test('permanent denial blocks both cameras', () async {
    messenger.setMockMethodCallHandler(channel, (_) async => 4);
    var opened = false;
    final result = await picker.pick(
      camera,
      documentCamera: () async {
        opened = true;
        return null;
      },
    );
    expect(
      result.status,
      ProfileDocumentImagePickStatus.permissionSettingsRequired,
    );
    expect(opened, isFalse);
    expect(system.calls, isEmpty);
  });

  test('selfie and gallery keep their system pickers', () async {
    Future<DocumentCameraResult?> unexpected() async =>
        fail('document camera opened');
    await picker.pick(camera, frontCamera: true, documentCamera: unexpected);
    await picker.pick(
      ProfileDocumentImageSource.gallery,
      documentCamera: unexpected,
    );
    expect(system.calls, [
      (ImageSource.camera, CameraDevice.front, 88, 1800.0),
      (ImageSource.gallery, CameraDevice.rear, 88, 1800.0),
    ]);
  });
}
