import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';

class BroadcastBatteryScreen extends StatefulWidget {
  const BroadcastBatteryScreen({super.key});
  @override
  State<BroadcastBatteryScreen> createState() =>
      _BroadcastBatteryScreenState();
}

class _BroadcastBatteryScreenState extends State<BroadcastBatteryScreen> {
  final _battery = Battery();
  int _level = -1;
  BatteryState _state = BatteryState.unknown;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetch();
  }

  Future<void> _fetch() async {
    setState(() => _loading = true);
    try {
      final level = await _battery.batteryLevel;
      final state = await _battery.batteryState;
      if (mounted) {
        setState(() {
          _level = level;
          _state = state;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() { _level = -1; _loading = false; });
    }
  }

  String _stateText() {
    switch (_state) {
      case BatteryState.charging:    return 'Charging';
      case BatteryState.discharging: return 'Discharging';
      case BatteryState.full:        return 'Full';
      default:                       return 'Unknown';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Battery Status')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _level == -1
            ? Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline,
                  size: 48, color: Colors.grey),
              const SizedBox(height: 12),
              Text('Could not read battery info.\n'
                  'Try on a physical device.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600)),
            ],
          ),
        )
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Battery Information',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _Row(label: 'Battery Level', value: '$_level%'),
            const Divider(),
            _Row(label: 'Battery State', value: _stateText()),
            const Divider(),
            _Row(
              label: 'Intent',
              value: 'ACTION_BATTERY_CHANGED',
              valueStyle: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade600,
                  fontFamily: 'monospace'),
            ),
            const SizedBox(height: 32),
            // Simple linear battery bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: _level / 100,
                minHeight: 20,
                backgroundColor: Colors.grey.shade200,
                color: _level >= 50
                    ? Colors.green
                    : _level >= 20
                    ? Colors.orange
                    : Colors.red,
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton(
              onPressed: _fetch,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4)),
              ),
              child: const Text('Refresh'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label, value;
  final TextStyle? valueStyle;
  const _Row({required this.label, required this.value, this.valueStyle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(fontSize: 15, color: Colors.black54)),
          Text(value,
              style: valueStyle ??
                  const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}