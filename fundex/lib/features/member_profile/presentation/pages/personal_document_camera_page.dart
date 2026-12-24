import 'dart:async';

import 'package:camera/camera.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../../../../app/support/app_permission_dialogs.dart';
import '../support/document_capture_plan.dart';
import '../support/profile_document_image_picker.dart';
import '../widgets/document_camera_viewfinder.dart';
import '../widgets/document_capture_steps.dart';
import '../widgets/personal_profile_step_widgets.dart';

class PersonalDocumentCameraPage extends StatefulWidget {
  const PersonalDocumentCameraPage({
    super.key,
    required this.documentName,
    required this.sides,
    required this.photos,
    required this.nextLabel,
    required this.onPick,
  });

  final String documentName;
  final List<DocumentSide> sides;
  final Map<DocumentSide, String> photos;
  final String nextLabel;
  final Future<String?> Function(
    DocumentSide,
    ProfileDocumentImageSource,
    String?,
  )
  onPick;

  @override
  State<PersonalDocumentCameraPage> createState() =>
      _PersonalDocumentCameraPageState();
}

class _PersonalDocumentCameraPageState extends State<PersonalDocumentCameraPage>
    with WidgetsBindingObserver {
  CameraController? _camera;
  Future<void> _released = Future.value();
  int _generation = 0;
  String? _photo;
  bool _busy = false;
  bool _failed = false;
  bool _checking = false;
  bool _denied = false;
  bool _saving = false;
  late final _photos = Map.of(widget.photos);
  late DocumentSide? _side = nextDocumentSide(widget.sides, _photos);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (_side != null) _start();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_photo != null || _side == null || _saving || _checking) return;
    if (state == AppLifecycleState.resumed) {
      _start();
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _release();
      setState(() => _busy = false);
    }
  }

  void _release() {
    _generation++;
    final camera = _camera;
    _camera = null;
    if (camera != null) _released = camera.dispose().catchError((Object _) {});
  }

  Future<void> _start() async {
    if (_camera != null ||
        _photo != null ||
        _side == null ||
        _checking ||
        _saving) {
      return;
    }
    final generation = ++_generation;
    setState(() => _failed = false);
    try {
      await _released;
      if (!mounted || generation != _generation) return;
      _checking = true;
      try {
        final failure = await ensureProfilePhotoPermission(
          ProfileDocumentImageSource.camera,
        );
        if (!mounted || generation != _generation) return;
        if (failure != null) {
          setState(() => _denied = true);
          return;
        }
        _denied = false;
      } finally {
        _checking = false;
      }
      if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.paused) {
        return;
      }
      final cameras = await availableCameras();
      if (!mounted || generation != _generation) return;
      final rear = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
      );
      final camera = CameraController(
        rear,
        ResolutionPreset.veryHigh,
        enableAudio: false,
      );
      _camera = camera;
      await camera.initialize();
      if (!mounted || generation != _generation) return;
      try {
        await camera.setFlashMode(FlashMode.off);
      } on CameraException {
        // Some rear cameras have no flash control.
      }
      if (mounted && generation == _generation) setState(() {});
    } catch (_) {
      if (!mounted || generation != _generation) return;
      _release();
      setState(() => _failed = true);
    }
  }

  Future<void> _capture() async {
    final camera = _camera;
    if (_busy ||
        camera == null ||
        !camera.value.isInitialized ||
        camera.value.isTakingPicture) {
      return;
    }
    setState(() => _busy = true);
    try {
      final shot = await camera.takePicture();
      if (!mounted || camera != _camera) {
        await discardDocumentCapture(shot.path);
        return;
      }
      _release();
      setState(() {
        _photo = shot.path;
        _busy = false;
      });
    } catch (_) {
      if (!mounted || camera != _camera) return;
      setState(() => _busy = false);
      AppNotice.show(context, message: context.l10n.profileDocumentPickFailed);
    }
  }

  void _retake() {
    final path = _photo;
    if (path == null) return;
    _photo = null;
    unawaited(discardDocumentCapture(path));
    _start();
  }

  Future<void> _save(ProfileDocumentImageSource source) async {
    final side = _side;
    if (_busy ||
        _saving ||
        side == null ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final path = _photo;
    _release();
    setState(() {
      _saving = true;
      _photo = null;
    });
    try {
      await _released;
      if (!mounted) return;
      final url = await widget.onPick(side, source, path);
      if (!mounted || url == null) return;
      _photos[side] = url;
      _side = nextDocumentSide(widget.sides, _photos);
    } finally {
      if (path != null) await discardDocumentCapture(path);
      if (mounted) {
        setState(() => _saving = false);
        if (_side != null && !_denied) _start();
      }
    }
  }

  void _gallery() => _save(ProfileDocumentImageSource.gallery);
  void _confirm() => _save(ProfileDocumentImageSource.camera);

  void _back() {
    if (_busy || _saving) return;
    if (_side != null && nextDocumentSide(widget.sides, _photos) == null) {
      _release();
      final path = _photo;
      if (path != null) unawaited(discardDocumentCapture(path));
      setState(() {
        _photo = null;
        _side = null;
      });
      return;
    }
    Navigator.of(context).maybePop();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _release();
    final path = _photo;
    if (path != null) unawaited(discardDocumentCapture(path));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final camera = _camera;
    final photo = _photo;
    final side = _side;
    final reviewingReplacement =
        side != null && nextDocumentSide(widget.sides, _photos) == null;
    return PopScope<bool>(
      canPop: !_busy && !_saving && !reviewingReplacement,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && reviewingReplacement) _back();
      },
      child: Scaffold(
        backgroundColor: AppColorTokens.brandNavy,
        appBar: AppNavigationBar.standardBack(
          context,
          title: widget.documentName,
          onBack: _back,
        ),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              const PersonalIdentityProgress(),
              DocumentCaptureSteps(
                sides: widget.sides,
                side: side,
                completed: _photos.keys.toSet(),
              ),
              if (MediaQuery.orientationOf(context) == Orientation.portrait)
                DocumentCapturePrompt(side: side),
              Expanded(
                child: switch ((side, photo)) {
                  _ when _saving => const _LoadingCamera(),
                  (null, _) => DocumentCaptureSummary(
                    sides: widget.sides,
                    photos: _photos,
                    nextLabel: widget.nextLabel,
                    onRetake: (value) {
                      _side = value;
                      _start();
                    },
                    onNext: () {
                      if (ModalRoute.of(context)?.isCurrent == true) {
                        Navigator.of(context).pop(true);
                      }
                    },
                  ),
                  (_, final String path) => DocumentCaptureReview(
                    path: path,
                    onConfirm: _confirm,
                    onRetake: _retake,
                  ),
                  _ when _failed || _denied => Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _denied
                                ? l.profileDocumentCameraPermissionRequired
                                : l.profileDocumentPickFailed,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(color: AppColorTokens.brandWhite),
                          ),
                          const SizedBox(height: 16),
                          AppButton(
                            label: _denied
                                ? l.commonOpenSettings
                                : l.documentCameraFallback,
                            onPressed: _denied
                                ? () => showAppPermissionSettingsDialog(
                                    context,
                                    permission: AppPermissionKind.camera,
                                  )
                                : _confirm,
                          ),
                          TextButton(
                            style: TextButton.styleFrom(
                              foregroundColor: AppColorTokens.brandWhite,
                            ),
                            onPressed: _gallery,
                            child: Text(l.profileDocumentPickFromGallery),
                          ),
                          if (!_denied)
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: AppColorTokens.brandWhite,
                              ),
                              onPressed: _start,
                              child: Text(l.commonRetry),
                            ),
                        ],
                      ),
                    ),
                  ),
                  (final DocumentSide active, _)
                      when camera != null && camera.value.isInitialized =>
                    DocumentCameraViewfinder(
                      camera: camera,
                      side: active,
                      onCapture: _busy ? null : _capture,
                      onGallery: _busy ? null : _gallery,
                    ),
                  _ => const _LoadingCamera(),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoadingCamera extends StatelessWidget {
  const _LoadingCamera();
  @override
  Widget build(BuildContext context) => const Center(
    child: CircularProgressIndicator(color: AppColorTokens.brandWhite),
  );
}
