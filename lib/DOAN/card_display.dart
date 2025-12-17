import 'package:flutter/material.dart';
import 'dart:math' show pi;

// Widget chỉ dùng để tạo hiệu ứng xếp chồng (phần thẻ mờ)
class CardStack extends StatelessWidget {
  final Color color;

  const CardStack({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      height: 400,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

// Widget hiển thị khi danh sách thẻ rỗng
class EmptyCardPlaceholder extends StatelessWidget {
  const EmptyCardPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final darkText = const Color(0xFF263238);
    return Container(
      width: 300,
      height: 400,
      padding: const EdgeInsets.all(30.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).colorScheme.surfaceVariant,
          width: 0.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2), // Shadow nhẹ nhàng
            spreadRadius: 2,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.lightbulb_outline,
              size: 48,
              color: darkText.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              'Chạm vào nút "Tạo Thẻ Mới" bên dưới để bắt đầu bộ thẻ của bạn!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                color: darkText.withOpacity(0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget chứa nội dung của Flashcard (Mặt trước/Mặt sau)
class CardContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isFront;

  const CardContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isFront,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final darkText = const Color(0xFF263238);

    return Container(
      width: 300,
      height: 400,
      padding: const EdgeInsets.all(30.0),
      decoration: BoxDecoration(
        color: isFront
            ? Colors.white
            : const Color(0xFFF9F9F9), // Màu trắng sáng
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colorScheme.surfaceVariant, width: 0.5),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2), // Shadow nhẹ nhàng
            spreadRadius: 2,
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            isFront ? 'WORD' : 'DEFINITION',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colorScheme.secondary, // Soft Green
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: isFront ? 38 : 24,
              fontWeight: FontWeight.w900,
              color: darkText,
            ),
          ),
          const SizedBox(height: 30),
          if (!isFront) // Chỉ hiển thị ví dụ ở mặt sau
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontStyle: FontStyle.italic,
                color: darkText.withOpacity(0.7),
              ),
            )
          else
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: darkText.withOpacity(0.5),
              ),
            ),
        ],
      ),
    );
  }
}

// Widget Flashcard có hiệu ứng lật 3D
class FlashcardFlipper extends StatelessWidget {
  final bool isFront;
  final Widget front;
  final Widget back;
  final VoidCallback onTap;

  const FlashcardFlipper({
    super.key,
    required this.isFront,
    required this.front,
    required this.back,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 700), // Thời gian lật thẻ
        transitionBuilder: (Widget widget, Animation<double> animation) {
          final isFrontWidget = widget.key == const ValueKey(true);
          final rotation = Tween<double>(
            // Góc quay bắt đầu và kết thúc
            begin: isFrontWidget ? pi : -pi,
            end: 0,
          ).animate(animation);

          // Lật 3D
          return AnimatedBuilder(
            animation: rotation,
            child: widget,
            builder: (BuildContext context, Widget? child) {
              // Tính toán góc quay thực tế
              final angle = isFrontWidget
                  ? rotation.value
                  : rotation.value + pi;

              // FIX: Phải xoay ngược nội dung của mặt sau 180 độ (pi) để chữ không bị ngược
              Widget rotatedChild = child!;
              if (!isFrontWidget) {
                rotatedChild = Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.rotationY(
                    pi,
                  ), // Xoay 180 độ cho nội dung mặt sau
                  child: child,
                );
              }

              // Áp dụng hiệu ứng lật chính
              return Transform(
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001) // Perspective (Tạo độ sâu 3D)
                  ..rotateY(angle),
                alignment: Alignment.center,
                child:
                    rotatedChild, // Sử dụng child đã được xoay (nếu là mặt sau)
              );
            },
          );
        },
        // Đặt key cho mỗi mặt để AnimatedSwitcher biết khi nào cần chuyển đổi
        child: isFront
            ? KeyedSubtree(key: const ValueKey(true), child: front)
            : KeyedSubtree(key: const ValueKey(false), child: back),
      ),
    );
  }
}