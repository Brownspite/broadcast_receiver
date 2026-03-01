import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ImageScaleScreen extends StatefulWidget {
  const ImageScaleScreen({super.key});
  @override
  State<ImageScaleScreen> createState() => _ImageScaleScreenState();
}

class _ImageScaleScreenState extends State<ImageScaleScreen> {
  double _scale = 1.0;
  double _prevScale = 1.0;
  Offset _offset = Offset.zero;
  Offset _prevOffset = Offset.zero;

  static const _url =
      'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1200&q=80';

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Hint bar
        Container(
          width: double.infinity,
          color: Colors.grey.shade100,
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              const Icon(Icons.pinch, size: 16, color: Colors.black54),
              const SizedBox(width: 8),
              const Text('Pinch to zoom in / out',
                  style: TextStyle(fontSize: 13, color: Colors.black54)),
              const Spacer(),
              if (_scale != 1.0)
                GestureDetector(
                  onTap: () => setState(() {
                    _scale = 1.0;
                    _offset = Offset.zero;
                  }),
                  child: const Text('Reset',
                      style: TextStyle(
                          fontSize: 13, color: Colors.blue)),
                ),
            ],
          ),
        ),
        const Divider(height: 1),

        // Image
        Expanded(
          child: GestureDetector(
            onScaleStart: (d) {
              _prevScale = _scale;
              _prevOffset = _offset;
            },
            onScaleUpdate: (d) {
              setState(() {
                _scale = (_prevScale * d.scale).clamp(0.5, 6.0);
                if (_scale > 1.0) _offset = _prevOffset + d.focalPointDelta;
              });
            },
            child: Container(
              color: Colors.white,
              child: ClipRect(
                child: Transform.translate(
                  offset: _offset,
                  child: Transform.scale(
                    scale: _scale,
                    child: CachedNetworkImage(
                      imageUrl: _url,
                      fit: BoxFit.contain,
                      width: double.infinity,
                      height: double.infinity,
                      placeholder: (_, __) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                      errorWidget: (_, __, ___) => const Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.broken_image,
                                size: 48, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('Could not load image',
                                style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // Scale readout
        Container(
          width: double.infinity,
          color: Colors.grey.shade100,
          padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Text(
            'Scale: ${_scale.toStringAsFixed(2)}×',
            style:
            const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ),
      ],
    );
  }
}