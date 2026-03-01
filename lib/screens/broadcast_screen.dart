import 'package:flutter/material.dart';
import 'broadcast_custom_input_screen.dart';
import 'broadcast_battery_screen.dart';

class BroadcastScreen extends StatefulWidget {
  const BroadcastScreen({super.key});
  @override
  State<BroadcastScreen> createState() => _BroadcastScreenState();
}

class _BroadcastScreenState extends State<BroadcastScreen> {
  String _selected = 'Custom broadcast receiver';

  final _options = const [
    'Custom broadcast receiver',
    'System battery notification receiver',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            'Select a broadcast type',
            style: TextStyle(fontSize: 15, color: Colors.black87),
          ),
          const SizedBox(height: 16),

          // Dropdown matching the "Custom ▼" in the screenshot
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400),
              borderRadius: BorderRadius.circular(4),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: _selected,
                isExpanded: true,
                icon: const Icon(Icons.arrow_drop_down, color: Colors.black54),
                style: const TextStyle(fontSize: 15, color: Colors.black87),
                onChanged: (v) => setState(() => _selected = v!),
                items: _options
                    .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // "Proceed" button — plain outlined style matching screenshot
          OutlinedButton(
            onPressed: _proceed,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              side: BorderSide(color: Colors.grey.shade400),
              padding:
              const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4)),
            ),
            child: const Text('Proceed', style: TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  void _proceed() {
    if (_selected == 'Custom broadcast receiver') {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const BroadcastCustomInputScreen()));
    } else {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const BroadcastBatteryScreen()));
    }
  }
}