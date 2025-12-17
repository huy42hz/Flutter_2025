import 'package:flutter/material.dart';
import 'dart:math' show pi;

// Định nghĩa mô hình dữ liệu cho Flashcard
class Flashcard {
  final String word;
  final String definition;
  final String example;

  Flashcard({
    required this.word,
    required this.definition,
    required this.example,
  });
}

// Dữ liệu mẫu ban đầu (Có thể được chỉnh sửa trong quá trình sử dụng)
final List<Flashcard> flashcards = [
  Flashcard(
    word: "Ephemeral",
    definition: "Tồn tại trong thời gian rất ngắn; phù du.",
    example: "The beauty of the cherry blossoms is ephemeral.",
  ),
  Flashcard(
    word: "Ubiquitous",
    definition: "Có mặt ở khắp mọi nơi; phổ biến.",
    example: "Mobile phones are now ubiquitous across the globe.",
  ),
  Flashcard(
    word: "Nefarious",
    definition:
        "Độc ác, vô đạo đức (thường dùng để mô tả hành động hoặc kế hoạch).",
    example: "The villain's nefarious plot was eventually foiled.",
  ),
  Flashcard(
    word: "Resilience",
    definition: "Khả năng hồi phục nhanh chóng sau khó khăn.",
    example: "The team showed great resilience after losing the first game.",
  ),
  Flashcard(
    word: "Serendipity",
    definition:
        "Khả năng hoặc hành động tìm thấy những thứ quý giá hoặc thú vị một cách tình cờ.",
    example: "Finding the perfect job was a moment of pure serendipity.",
  ),
];

void main() {
  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Light Theme với màu Pastel (Soft Theme)
    return MaterialApp(
      title: 'English Flashcard App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF90CAF9), // Light Blue
        scaffoldBackgroundColor: const Color(
          0xFFF0F4F8,
        ), // Nền Off-white/Xám nhạt
        useMaterial3: true,
        fontFamily: 'Inter',
        colorScheme:
            ColorScheme.fromSwatch(
              primarySwatch: Colors.blue,
              brightness: Brightness.light,
            ).copyWith(
              secondary: const Color(0xFF81C784), // Soft Green
            ),
      ),
      home: const FlashcardHomePage(),
    );
  }
}

// Widget nền (Background) đơn giản cho giao diện sáng
class _BackgroundContainer extends StatelessWidget {
  final Widget child;

  const _BackgroundContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: child,
    );
  }
}

class FlashcardHomePage extends StatefulWidget {
  const FlashcardHomePage({super.key});

  @override
  State<FlashcardHomePage> createState() => _FlashcardHomePageState();
}

class _FlashcardHomePageState extends State<FlashcardHomePage> {
  int _currentIndex = 0;
  bool _isFront = true;
  // Sử dụng danh sách tĩnh để giữ lại các thẻ đã thêm
  List<Flashcard> _flashcards = flashcards;

  // Thêm một flashcard mới vào danh sách
  void _addFlashcard(Flashcard card) {
    setState(() {
      _flashcards.add(card);
      // Chuyển ngay đến thẻ vừa tạo
      _currentIndex = _flashcards.length - 1;
      _isFront = true;
    });
  }

  // Mở màn hình tạo thẻ mới
  void _navigateToAddCardScreen() async {
    final newCard = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddFlashcardScreen()),
    );

    if (newCard != null && newCard is Flashcard) {
      _addFlashcard(newCard);
    }
  }

  // Chuyển sang thẻ tiếp theo
  void _nextCard() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _isFront = true;
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
    });
  }

  // Lật thẻ
  void _flipCard() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _isFront = !_isFront;
    });
  }

  // Chuyển về thẻ trước đó
  void _previousCard() {
    if (_flashcards.isEmpty) return;
    setState(() {
      _isFront = true;
      _currentIndex =
          (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final bool isEmpty = _flashcards.isEmpty;
    final Flashcard? currentCard = isEmpty ? null : _flashcards[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FLASHCARD TIẾNG ANH',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 22,
            color: Color(0xFF263238), // Dark Text
          ),
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
      ),
      body: _BackgroundContainer(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              // Hiển thị chỉ số thẻ hiện tại
              Padding(
                padding: const EdgeInsets.only(bottom: 30.0),
                child: Text(
                  isEmpty
                      ? 'Chưa có thẻ nào. Hãy tạo thẻ mới!'
                      : 'Thẻ ${_currentIndex + 1} / ${_flashcards.length}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: colorScheme.secondary,
                    letterSpacing: 1.5,
                  ),
                ),
              ),

              // Hiệu ứng thẻ xếp chồng và lật
              Stack(
                alignment: Alignment.center,
                children: [
                  // Thẻ mờ phía sau (Stack effect 1 - Pastel Pink)
                  if (!isEmpty)
                    Transform.translate(
                      offset: const Offset(20, 15),
                      child: Opacity(
                        opacity: 0.6,
                        child: _CardStack(color: const Color(0xFFFFCCBC)),
                      ),
                    ),
                  // Thẻ mờ phía sau (Stack effect 2 - Pastel Blue)
                  if (!isEmpty)
                    Transform.translate(
                      offset: const Offset(10, 8),
                      child: Opacity(
                        opacity: 0.8,
                        child: _CardStack(color: const Color(0xFFB3E5FC)),
                      ),
                    ),
                  // Flashcard chính với hiệu ứng lật
                  if (currentCard != null)
                    FlashcardFlipper(
                      isFront: _isFront,
                      onTap: _flipCard,
                      front: _CardContent(
                        title: currentCard.word,
                        subtitle: 'Chạm để xem định nghĩa',
                        isFront: true,
                      ),
                      back: _CardContent(
                        title: currentCard.definition,
                        subtitle: 'Ví dụ: ${currentCard.example}',
                        isFront: false,
                      ),
                    )
                  else
                    const _EmptyCardPlaceholder(), // Thẻ giả nếu danh sách rỗng
                ],
              ),

              // Các nút điều khiển tùy chỉnh
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // Nút "Thẻ Trước"
                  _CustomControlButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    label: 'Trước',
                    onPressed: _previousCard,
                    backgroundColor: colorScheme.primary.withOpacity(0.1),
                    iconColor: colorScheme.primary,
                    enabled: !isEmpty,
                  ),

                  // Nút "Lật Thẻ"
                  _CustomControlButton(
                    icon: Icons.flip_rounded,
                    label: 'Lật Thẻ',
                    onPressed: _flipCard,
                    backgroundColor: colorScheme.secondary,
                    iconColor: Colors.white,
                    enabled: !isEmpty,
                  ),

                  // Nút "Thẻ Tiếp"
                  _CustomControlButton(
                    icon: Icons.arrow_forward_ios_rounded,
                    label: 'Tiếp',
                    onPressed: _nextCard,
                    backgroundColor: colorScheme.primary.withOpacity(0.1),
                    iconColor: colorScheme.primary,
                    enabled: !isEmpty,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      // Nút Floating Action Button để tạo Flashcard mới
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _navigateToAddCardScreen,
        label: const Text(
          'Tạo Thẻ Mới',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        icon: const Icon(Icons.add),
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
        elevation: 4.0,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// Widget chỉ dùng để tạo hiệu ứng xếp chồng (phần thẻ mờ)
class _CardStack extends StatelessWidget {
  final Color color;

  const _CardStack({required this.color});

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
class _EmptyCardPlaceholder extends StatelessWidget {
  const _EmptyCardPlaceholder();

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
            color: Colors.grey.withOpacity(0.2),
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
class _CardContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isFront;

  const _CardContent({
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

// Widget Flashcard có hiệu ứng lật 3D (Đã sửa lỗi chữ bị ngược)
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

// Widget Nút Điều Khiển Tùy chỉnh (Minimalist Style)
class _CustomControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color iconColor;
  final bool enabled;

  const _CustomControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.backgroundColor,
    required this.iconColor,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final actualBackgroundColor = enabled
        ? backgroundColor
        : Colors.grey.shade300;
    final actualIconColor = enabled ? iconColor : Colors.grey.shade500;
    final actualOnPressed = enabled ? onPressed : () {};

    return Column(
      children: [
        InkWell(
          onTap: actualOnPressed,
          borderRadius: BorderRadius.circular(50),
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: actualBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: actualIconColor.withOpacity(0.2),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: actualIconColor, size: 30),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: actualIconColor.withOpacity(0.8),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// Màn hình để thêm Flashcard mới
class AddFlashcardScreen extends StatefulWidget {
  const AddFlashcardScreen({super.key});

  @override
  State<AddFlashcardScreen> createState() => _AddFlashcardScreenState();
}

class _AddFlashcardScreenState extends State<AddFlashcardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _wordController = TextEditingController();
  final _definitionController = TextEditingController();
  final _exampleController = TextEditingController();

  @override
  void dispose() {
    _wordController.dispose();
    _definitionController.dispose();
    _exampleController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final newCard = Flashcard(
        word: _wordController.text.trim(),
        definition: _definitionController.text.trim(),
        example: _exampleController.text.trim(),
      );
      // Trả lại Flashcard mới về màn hình chính
      Navigator.pop(context, newCard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TẠO THẺ HỌC MỚI',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF263238),
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _BackgroundContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text(
                  'Nhập thông tin chi tiết cho thẻ học của bạn:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF455A64),
                  ),
                ),
                const SizedBox(height: 32),

                // Trường nhập TỪ VỰNG (Word)
                _buildTextFormField(
                  controller: _wordController,
                  labelText: 'Từ Vựng (WORD)',
                  hintText: 'Ví dụ: Serendipity',
                  icon: Icons.sort_by_alpha,
                  colorScheme: colorScheme,
                ),
                const SizedBox(height: 24),

                // Trường nhập ĐỊNH NGHĨA (Definition)
                _buildTextFormField(
                  controller: _definitionController,
                  labelText: 'Định Nghĩa (DEFINITION)',
                  hintText:
                      'Ví dụ: Khả năng tìm thấy điều thú vị một cách tình cờ.',
                  icon: Icons.text_fields,
                  maxLines: 3,
                  colorScheme: colorScheme,
                ),
                const SizedBox(height: 24),

                // Trường nhập VÍ DỤ (Example)
                _buildTextFormField(
                  controller: _exampleController,
                  labelText: 'Ví Dụ (EXAMPLE)',
                  hintText: 'Ví dụ: Finding the perfect job was serendipity.',
                  icon: Icons.lightbulb_outline,
                  maxLines: 2,
                  colorScheme: colorScheme,
                  required: false,
                ),
                const SizedBox(height: 40),

                // Nút LƯU THẺ
                ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'LƯU THẺ HỌC',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    required IconData icon,
    required ColorScheme colorScheme,
    int maxLines = 1,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: Icon(icon, color: colorScheme.primary),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        fillColor: Colors.white,
        filled: true,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 16,
        ),
      ),
      validator: (value) {
        if (required && (value == null || value.trim().isEmpty)) {
          return 'Trường này không được để trống.';
        }
        return null;
      },
    );
  }
}
