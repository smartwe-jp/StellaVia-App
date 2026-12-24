import 'dart:async';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:core_ui_kit/core_ui_kit.dart';
import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations_ext.dart';
import '../support/profile_document_image_picker.dart';
import 'personal_face_panel.dart';
import 'personal_camera_shutter.dart';

typedef SelfieGuideBuilder =
    Widget Function(
      Widget? preview,
      Future<void> Function(Future<void> Function()) withCameraPaused,
    );

class PersonalSelfieCamera extends StatefulWidget {
  const PersonalSelfieCamera({
    super.key,
    this.guideBuilder,
    required this.onConfirm,
    required this.onPick,
    required this.onGallery,
    required this.showProgress,
    required this.footer,
    required this.busy,
  });
  final SelfieGuideBuilder? guideBuilder;
  final Future<String?> Function(String) onConfirm;
  final Future<void> Function()? onPick;
  final Future<void> Function() onGallery;
  final bool showProgress, busy;
  final List<Widget> footer;

  @override
  State<PersonalSelfieCamera> createState() => _PersonalSelfieCameraState();
}

class _PersonalSelfieCameraState extends State<PersonalSelfieCamera>
    with WidgetsBindingObserver {
  CameraController? _camera;
  Future<void> _released = Future.value();
  int _generation = 0;
  bool _busy = false, _checking = false, _unavailable = false;
  String? _shot;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _start();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_checking || _busy || _shot != null || widget.busy) return;
    if (state == AppLifecycleState.resumed) {
      _start();
    } else if (state == AppLifecycleState.inactive ||
        state == AppLifecycleState.paused) {
      _release();
      setState(() {});
    }
  }

  void _release() {
    _generation++;
    final camera = _camera;
    _camera = null;
    if (camera != null) _released = camera.dispose().catchError((Object _) {});
  }

  Future<void> _start() async {
    if (_busy ||
        widget.busy ||
        _shot != null ||
        _camera != null ||
        _checking ||
        ModalRoute.of(context)?.isCurrent != true) {
      return;
    }
    final generation = ++_generation;
    try {
      await _released;
      if (!mounted || generation != _generation) return;
      _checking = true;
      final failure = await ensureProfilePhotoPermission(
        ProfileDocumentImageSource.camera,
      );
      _checking = false;
      if (!mounted || generation != _generation) return;
      if (failure != null) {
        setState(() => _unavailable = true);
        return;
      }
      if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.paused) {
        return;
      }
      final cameras = await availableCameras();
      if (!mounted || generation != _generation) return;
      final front = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
      );
      final camera = CameraController(
        front,
        ResolutionPreset.veryHigh,
        enableAudio: false,
      );
      _camera = camera;
      await camera.initialize();
      if (mounted && generation == _generation) {
        setState(() => _unavailable = false);
      }
    } catch (_) {
      if (!mounted || generation != _generation) return;
      _checking = false;
      _release();
      setState(() => _unavailable = true);
    } finally {
      if (generation == _generation) _checking = false;
    }
  }

  Future<void> _take() async {
    final camera = _camera;
    if (camera == null || _busy || !camera.value.isInitialized) return;
    setState(() => _busy = true);
    try {
      final photo = await camera.takePicture();
      if (!mounted || camera != _camera) {
        await discardDocumentCapture(photo.path);
        return;
      }
      _release();
      _shot = photo.path;
    } catch (_) {
      if (mounted) {
        AppNotice.show(
          context,
          message: context.l10n.profileDocumentPickFailed,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _change({
    bool confirm = false,
    Future<void> Function()? action,
  }) async {
    if (_busy || widget.busy || _checking) return;
    final path = _shot;
    _release();
    setState(() {
      if (!confirm) _shot = null;
      _busy = true;
    });
    try {
      await _released;
      if (!mounted) return;
      if (confirm && path != null) await widget.onConfirm(path);
      if (action != null) await action();
    } finally {
      _shot = null;
      if (path != null) await discardDocumentCapture(path);
      if (mounted) {
        setState(() => _busy = false);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && !widget.busy) _start();
        });
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _release();
    final path = _shot;
    if (path != null) unawaited(discardDocumentCapture(path));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final camera = _camera;
    final shot = _shot;
    final ready = camera != null && camera.value.isInitialized;
    final busy = _busy || widget.busy;
    final portrait = MediaQuery.orientationOf(context) == Orientation.portrait;
    final size = camera?.value.previewSize;
    final preview = shot != null
        ? Image.file(File(shot), fit: BoxFit.cover)
        : ready && size != null
        ? FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: portrait ? size.height : size.width,
              height: portrait ? size.width : size.height,
              child: CameraPreview(camera),
            ),
          )
        : null;
    final guide = widget.guideBuilder;
    if (guide != null) {
      return guide(preview, (action) => _change(action: action));
    }
    return PersonalFacePanel(
      showProgress: widget.showProgress,
      instruction: shot == null
          ? l.memberProfileSelfieDescription
          : l.personalFaceReview,
      preview: preview,
      actions: [
        if (shot != null) ...[
          AppButton(
            label: l.documentCameraUse,
            isLoading: busy,
            onPressed: busy ? null : () => _change(confirm: true),
          ),
          TextButton(
            onPressed: busy ? null : () => _change(),
            child: Text(
              l.documentCameraRetake,
              style: context.appTextTheme.body.copyWith(
                color: AppColorTokens.brandWhite,
              ),
            ),
          ),
        ] else ...[
          if (_unavailable)
            AppButton(
              label: l.memberProfileSelfieTitle,
              isLoading: widget.busy,
              onPressed: busy ? null : () => _change(action: widget.onPick),
            )
          else
            SizedBox(
              height: 80,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PersonalCameraShutter(
                    onCapture: ready && !busy ? _take : null,
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: IconButton(
                      tooltip: l.profileDocumentPickFromGallery,
                      color: AppColorTokens.brandWhite,
                      onPressed: busy || !ready
                          ? null
                          : () => _change(action: widget.onGallery),
                      icon: const Icon(Icons.photo_library_outlined),
                    ),
                  ),
                ],
              ),
            ),
          ...widget.footer,
        ],
      ],
    );
  }
}
