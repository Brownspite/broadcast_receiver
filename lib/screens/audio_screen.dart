import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

class AudioScreen extends StatefulWidget {
  const AudioScreen({super.key});
  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  final _player = AudioPlayer();
  PlayerState _state = PlayerState.stopped;
  Duration _duration = Duration.zero;
  Duration _position = Duration.zero;
  bool _loading = false;

  static const _url =
      'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';

  @override
  void initState() {
    super.initState();
    _player.onPlayerStateChanged
        .listen((s) { if (mounted) setState(() => _state = s); });
    _player.onDurationChanged
        .listen((d) { if (mounted) setState(() => _duration = d); });
    _player.onPositionChanged
        .listen((p) { if (mounted) setState(() => _position = p); });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  bool get _isPlaying => _state == PlayerState.playing;

  String _fmt(Duration d) {
    String p(int n) => n.toString().padLeft(2, '0');
    return '${p(d.inMinutes)}:${p(d.inSeconds.remainder(60))}';
  }

  Future<void> _togglePlay() async {
    if (_isPlaying) {
      await _player.pause();
    } else {
      setState(() => _loading = true);
      await _player.play(UrlSource(_url));
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Simple music icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade100,
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Icon(
              Icons.music_note,
              size: 56,
              color: _isPlaying ? Colors.black87 : Colors.grey.shade400,
            ),
          ),
          const SizedBox(height: 24),

          const Text('SoundHelix Song 1',
              style:
              TextStyle(fontSize: 17, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text('Sample Audio',
              style: TextStyle(
                  fontSize: 13, color: Colors.grey.shade500)),
          const SizedBox(height: 32),

          // Seek slider
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              thumbShape:
              const RoundSliderThumbShape(enabledThumbRadius: 6),
              trackHeight: 2,
            ),
            child: Slider(
              value: _duration.inSeconds > 0
                  ? _position.inSeconds
                  .toDouble()
                  .clamp(0, _duration.inSeconds.toDouble())
                  : 0,
              max: _duration.inSeconds.toDouble(),
              activeColor: Colors.black87,
              inactiveColor: Colors.grey.shade300,
              onChanged: (v) =>
                  _player.seek(Duration(seconds: v.toInt())),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_fmt(_position),
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black54)),
                Text(_fmt(_duration),
                    style: const TextStyle(
                        fontSize: 12, color: Colors.black54)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.replay_10),
                onPressed: () => _player
                    .seek(_position - const Duration(seconds: 10)),
              ),
              const SizedBox(width: 8),
              IconButton(
                iconSize: 48,
                icon: _loading
                    ? const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
                    : Icon(
                  _isPlaying
                      ? Icons.pause_circle_outline
                      : Icons.play_circle_outline,
                ),
                onPressed: _togglePlay,
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.forward_10),
                onPressed: () => _player
                    .seek(_position + const Duration(seconds: 10)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _state != PlayerState.stopped
                ? () async {
              await _player.stop();
              setState(() => _position = Duration.zero);
            }
                : null,
            child: const Text('Stop',
                style: TextStyle(color: Colors.black54)),
          ),
        ],
      ),
    );
  }
}