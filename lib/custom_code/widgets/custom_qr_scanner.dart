// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

// FlutterFlow:
// import '/flutter_flow/flutter_flow_util.dart';

class CustomQrScanner extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;
  final bool paused;

  const CustomQrScanner({
    super.key,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.paused,
  });

  @override
  State<CustomQrScanner> createState() => _CustomQrScannerState();
}

class _CustomQrScannerState extends State<CustomQrScanner>
    with WidgetsBindingObserver {
  MobileScannerController? _controller;

  bool _userInitiated = false; // web: старт был по клику
  bool _hasError = false;

  // очередь операций, чтобы не было гонок start()
  Future<void> _op = Future.value();

  // антидубликат
  String? _lastCode;
  DateTime? _lastScanAt;

  MobileScannerController get controller => _controller!;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _controller = _newController();

    // На мобиле можно автозапускать. На WEB/Telegram — только кнопкой!
    if (!kIsWeb) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _startFromUserGesture(userGesture: true);
      });
    }
  }

  MobileScannerController _newController() {
    return MobileScannerController(
      autoStart: false,
      facing: CameraFacing.back,
      detectionSpeed: DetectionSpeed.noDuplicates,
      returnImage: false,
      formats: const [BarcodeFormat.qrCode],
    );
  }

  Future<void> _enqueue(Future<void> Function() fn) {
    _op = _op.then((_) => fn()).catchError((e, _) {
      debugPrint('camera op error: $e');
    });
    return _op;
  }

  Future<void> _startFromUserGesture({bool userGesture = true}) {
    return _enqueue(() async {
      if (!mounted || _controller == null) return;

      // Web: только после user gesture
      if (kIsWeb && !_userInitiated && !userGesture) return;

      // Если уже запущено/запускается — не трогаем
      if (controller.value.isRunning || controller.value.isStarting) return;

      try {
        await controller.start();
        if (!mounted) return;
        setState(() {
          _hasError = false;
          _userInitiated = _userInitiated || userGesture || !kIsWeb;
        });
      } on MobileScannerException catch (e) {
        // На webview это часто от гонок — не считаем фатальным
        if (e.errorCode ==
            MobileScannerErrorCode.controllerAlreadyInitialized) {
          if (mounted) setState(() => _hasError = false);
          return;
        }
        debugPrint('start error: $e');
        if (mounted) setState(() => _hasError = true);
      } catch (e) {
        debugPrint('start error: $e');
        if (mounted) setState(() => _hasError = true);
      }
    });
  }

  Future<void> _hardResetAndStart() {
    // Для “камера показалась и белый экран” в Telegram WebView
    return _enqueue(() async {
      if (!mounted) return;

      try {
        await _controller?.stop();
      } catch (_) {}
      try {
        await _controller?.dispose();
      } catch (_) {}

      _controller = _newController();

      if (!mounted) return;
      setState(() => _hasError = false);

      await Future.delayed(const Duration(milliseconds: 150));
      await _startFromUserGesture(userGesture: true);
    });
  }

  bool _appStateHasCodeAlready() {
    try {
      final v = (FFAppState().code ?? '').toString().trim();
      return v.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  bool _isDuplicate(String code) {
    final now = DateTime.now();
    if (_lastCode == code && _lastScanAt != null) {
      if (now.difference(_lastScanAt!) < const Duration(seconds: 2))
        return true;
    }
    _lastCode = code;
    _lastScanAt = now;
    return false;
  }

  Future<void> _onQrDetected(String code) async {
    if (widget.paused) return;
    if (_isDuplicate(code)) return;

    // если код уже есть — НЕ перезаписываем (иначе sheet будет плодиться)
    if (_appStateHasCodeAlready()) return;

    try {
      // Важно: через update (иначе уведомления могут не прийти)
      FFAppState().update(() {
        FFAppState().code = code;
      });
    } catch (_) {}
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Для Telegram/Web лучше НЕ стопать/стартовать автоматически.
    if (kIsWeb) return;

    if (state == AppLifecycleState.resumed) {
      unawaited(_startFromUserGesture(userGesture: true));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    try {
      _controller?.dispose();
    } catch (_) {}
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) return const SizedBox.shrink();

    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: SizedBox(
        width: widget.width,
        height: widget.height,
        child: Stack(
          children: [
            MobileScanner(
              controller: controller,
              fit: BoxFit.cover,
              onDetect: (capture) {
                if (widget.paused) return;

                final barcodes = capture.barcodes;
                if (barcodes.isEmpty) return;

                final code = barcodes.first.rawValue;
                if (code == null) return;

                unawaited(_onQrDetected(code));
              },
            ),
            ValueListenableBuilder<MobileScannerState>(
              valueListenable: controller,
              builder: (context, state, _) => _buildOverlay(state),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverlay(MobileScannerState state) {
    final err = state.error;

    if (err?.errorCode == MobileScannerErrorCode.controllerAlreadyInitialized) {
      return _Dim(
        child: _OverlayColumn(
          icon: Icons.qr_code_scanner,
          title: 'Сканер занят',
          subtitle: 'Нажми «Перезапустить сканер»',
          actionLabel: 'Перезапустить сканер',
          onAction: _hardResetAndStart,
        ),
      );
    }

    if (_hasError || err != null) {
      final message =
          err?.errorCode?.toString() ?? err?.toString() ?? 'Ошибка камеры';
      return _Dim(
        child: _OverlayColumn(
          icon: Icons.videocam_off,
          title: message,
          subtitle: 'Нажми «Перезапустить сканер»',
          actionLabel: 'Перезапустить сканер',
          onAction: _hardResetAndStart,
        ),
      );
    }

    if (!state.hasCameraPermission) {
      return _Dim(
        child: _OverlayColumn(
          icon: Icons.privacy_tip_outlined,
          title: 'Нет доступа к камере',
          subtitle: 'Нажми «Запустить сканер» и разреши доступ',
          actionLabel: 'Запустить сканер',
          onAction: () => _startFromUserGesture(userGesture: true),
        ),
      );
    }

    if (!state.isInitialized || state.isStarting) {
      return _Dim(
        child: _OverlayColumn.loading(
          title: 'Загрузка камеры…',
          showStartButton: kIsWeb && !_userInitiated,
          onStart: () => _startFromUserGesture(userGesture: true),
        ),
      );
    }

    // Пауза = только логическая (на web НЕ стопаем камеру)
    if (widget.paused) {
      return _Dim(
        child: _OverlayColumn.loading(title: 'Ожидание…'),
      );
    }

    // Web: если ещё не запускали жестом — просим нажать кнопку
    if (kIsWeb && !_userInitiated) {
      return _Dim(
        child: _OverlayColumn(
          icon: Icons.qr_code_scanner,
          title: 'Сканер не запущен',
          subtitle: 'Нажми «Запустить сканер»',
          actionLabel: 'Запустить сканер',
          onAction: () => _startFromUserGesture(userGesture: true),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}

class _Dim extends StatelessWidget {
  const _Dim({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.65),
      alignment: Alignment.center,
      child: child,
    );
  }
}

class _OverlayColumn extends StatelessWidget {
  const _OverlayColumn({
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  factory _OverlayColumn.loading({
    required String title,
    bool showStartButton = false,
    VoidCallback? onStart,
  }) {
    return _OverlayColumn(
      icon: Icons.hourglass_empty,
      title: title,
      subtitle: null,
      actionLabel: showStartButton ? 'Запустить сканер' : null,
      onAction: showStartButton ? onStart : null,
    );
  }

  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.white, size: 48),
        const SizedBox(height: 14),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white70, fontSize: 14),
          ),
        ],
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: onAction,
            child: Text(actionLabel!),
          ),
        ],
      ],
    );
  }
}

// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
