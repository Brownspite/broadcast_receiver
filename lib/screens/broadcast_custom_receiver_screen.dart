import 'package:flutter/material.dart';

class BroadcastCustomReceiverScreen extends StatefulWidget {
  final String message;
  const BroadcastCustomReceiverScreen({super.key, required this.message});
  @override
  State<BroadcastCustomReceiverScreen> createState() =>
      _BroadcastCustomReceiverScreenState();
}

class _BroadcastCustomReceiverScreenState
    extends State<BroadcastCustomReceiverScreen> {
  bool _received = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) setState(() => _received = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Broadcast Receiver')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: !_received
            ? const Center(child: CircularProgressIndicator())
            : Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Broadcast Received',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(4),
                color: Colors.grey.shade50,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Message:',
                      style: TextStyle(
                          fontSize: 13, color: Colors.black54)),
                  const SizedBox(height: 6),
                  Text(widget.message,
                      style: const TextStyle(fontSize: 15)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Intent action: com.cse489.CUSTOM_BROADCAST',
              style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                  fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }
}