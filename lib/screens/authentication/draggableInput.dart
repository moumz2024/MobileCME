import 'package:flutter/material.dart';

class FloatingTypingPreview extends StatefulWidget {
  final TextEditingController controller;
  const FloatingTypingPreview({super.key, required this.controller});

  @override
  _FloatingTypingPreviewState createState() => _FloatingTypingPreviewState();
}

class _FloatingTypingPreviewState extends State<FloatingTypingPreview> {
  Offset position = const Offset(100, 100);

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Draggable(
        feedback: _buildPreview(),
        childWhenDragging: Container(),
        onDragEnd: (details) {
          setState(() {
            position = details.offset;
          });
        },
        child: _buildPreview(),
      ),
    );
  }

  Widget _buildPreview() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        widget.controller.text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
