import 'package:flutter/material.dart';
import 'package:prospectra/screens/menu/timer/timer.dart';
import 'package:provider/provider.dart';


class DraggableFloatingTimer extends StatefulWidget {
  @override
  _DraggableFloatingTimerState createState() => _DraggableFloatingTimerState();
}

class _DraggableFloatingTimerState extends State<DraggableFloatingTimer> {
  Offset position = Offset(300, 100); // starting position

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<FloatingTimerController>(context);
    if (!controller.isVisible) return SizedBox.shrink();

    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Draggable(
        feedback: _buildTimer(controller),
        childWhenDragging: Container(),
        onDragEnd: (details) {
          setState(() {
            position = details.offset;
          });
        },
        child: _buildTimer(controller),
      ),
    );
  }

  Widget _buildTimer(FloatingTimerController controller) {
    return Material(
      elevation: 6,
      borderRadius: BorderRadius.circular(24),
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.timer, color: Colors.white),
            SizedBox(width: 8),
            Text(
              controller.formattedTime,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 8),
            GestureDetector(
              onTap: controller.stop,
              child: Icon(Icons.close, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
