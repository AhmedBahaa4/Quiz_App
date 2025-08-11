import 'package:flutter/material.dart';
import 'package:one_jj/models/answer_item_model.dart';

class AnswerItem extends StatefulWidget {
  final AnswerItemModel answermap;
  final VoidCallback qustionindexchangecollback;

  const AnswerItem({
    super.key,
    required this.answermap,
    required this.qustionindexchangecollback,
  });

  @override
  State<AnswerItem> createState() => _AnswerItemState();
}

class _AnswerItemState extends State<AnswerItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward(); // ✅ ضروري علشان يبدأ الأنيميشن
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTap() async {
    await _controller.reverse(); // تضغط - يصغر
    await _controller.forward(); // يرجع لحجمه
    widget.answermap.onPressed();
    widget.qustionindexchangecollback();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFBFD7ED),
              foregroundColor: Colors.white,
              elevation: 4,
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
            ),
            onPressed: _onTap,
            child: Text(
              widget.answermap.title,
              style: const TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F2D5A),
                letterSpacing: 1.0,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
