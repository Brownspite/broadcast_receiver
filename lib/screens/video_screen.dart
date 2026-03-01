import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});
  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  late VideoPlayerController _ctrl;
  bool _initialized = false;
  bool _error = false;

  static const _url =
      'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4';

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      _ctrl = VideoPlayerController.networkUrl(Uri.parse(_url));
      await _ctrl.initialize();
      _ctrl.addListener(() { if (mounted) setState(() {}); });
      if (mounted) setState(() => _initialized = true);
    } catch (_) {
      if (mounted) setState(() => _error = true);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  String _fmt(Duration d) {
    String p(int n) => n.toString().padLeft(2, '0');
    return '${p(d.inMinutes)}:${p(d.inSeconds.remainder(60))}';
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Video area
        AspectRatio(
          aspectRatio: _initialized ? _ctrl.value.aspectRatio : 16 / 9,
          child: Container(
            color: Colors.black,
            child: _error
                ? const Center(
                child: Text('Could not load video.',
                    style: TextStyle(color: Colors.white70)))
                : !_initialized
                ? const Center(child: CircularProgressIndicator(color: Colors.white))
                : VideoPlayer(_ctrl),
          ),
        ),
        const Divider(height: 1),

        // Controls
        if (_initialized && !_error)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              children: [
                // Slider
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbShape:
                    const RoundSliderThumbShape(enabledThumbRadius: 6),
                    trackHeight: 2,
                  ),
                  child: Slider(
                    value: _ctrl.value.position.inMilliseconds
                        .toDouble()
                        .clamp(0,
                        _ctrl.value.duration.inMilliseconds.toDouble()),
                    max: _ctrl.value.duration.inMilliseconds.toDouble(),
                    activeColor: Colors.black87,
                    inactiveColor: Colors.grey.shade300,
                    onChanged: (v) =>
                        _ctrl.seekTo(Duration(milliseconds: v.toInt())),
                  ),
                ),
                // Time row
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(_fmt(_ctrl.value.position),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                      Text(_fmt(_ctrl.value.duration),
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black54)),
                    ],
                  ),
                ),
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.replay_10),
                      onPressed: () => _ctrl.seekTo(
                          _ctrl.value.position -
                              const Duration(seconds: 10)),
                    ),
                    IconButton(
                      iconSize: 40,
                      icon: Icon(
                        _ctrl.value.isPlaying
                            ? Icons.pause_circle_outline
                            : Icons.play_circle_outline,
                      ),
                      onPressed: () => setState(() => _ctrl.value.isPlaying
                          ? _ctrl.pause()
                          : _ctrl.play()),
                    ),
                    IconButton(
                      icon: const Icon(Icons.forward_10),
                      onPressed: () => _ctrl.seekTo(
                          _ctrl.value.position +
                              const Duration(seconds: 10)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text('Big Buck Bunny · Sample Video',
                    style: TextStyle(
                        fontSize: 12, color: Colors.grey.shade500)),
                const SizedBox(height: 12),
              ],
            ),
          ),
      ],
    );
  }
}