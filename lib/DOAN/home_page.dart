import 'package:flutter/material.dart';
import 'package:flutter_application_1/DOAN/main.dart';
import 'package:flutter_application_1/DOAN/add_card_screen.dart';
import 'package:flutter_application_1/DOAN/card_display.dart';
import 'package:flutter_application_1/DOAN/control_button.dart';
import 'package:flutter_tts/flutter_tts.dart'; // TTS
import 'package:shared_preferences/shared_preferences.dart'; // Import SharedPreferences
import 'dart:convert'; // Import JSON

// Widget nền (Background) đơn giản cho giao diện sáng
class BackgroundContainer extends StatelessWidget {
  final Widget child;
  const BackgroundContainer({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: child,
    );
  }
}

class FlashcardHomePage extends StatefulWidget {
  final List<Flashcard> initialFlashcards;
  const FlashcardHomePage({super.key, required this.initialFlashcards});
  @override
  State<FlashcardHomePage> createState() => _FlashcardHomePageState();
}

class _FlashcardHomePageState extends State<FlashcardHomePage> {
  int _currentIndex = 0;
  bool _isFront = true;
  // Sử dụng danh sách tĩnh để giữ lại các thẻ đã thêm
  late List<Flashcard> _flashcards;
  // TTS instance
  late FlutterTts _flutterTts;
  bool _isSpeaking = false;

  @override
  void initState() {
    super.initState();
    _flashcards = []; // Khởi tạo rỗng, sẽ load từ storage
    _initTts();
    _loadFlashcards(); // Load dữ liệu từ SharedPreferences
  }

  // Hàm load flashcards từ SharedPreferences (với debug)
  Future<void> _loadFlashcards() async {
    print('DEBUG: Bắt đầu load flashcards...'); // Log để kiểm tra
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString('flashcards');
      final int? savedIndex = prefs.getInt('currentIndex'); // Load index nếu có
      if (jsonString != null) {
        print('DEBUG: Tìm thấy dữ liệu lưu, decode...'); // Log
        final List<dynamic> jsonList = json.decode(jsonString);
        setState(() {
          _flashcards = jsonList
              .map<Flashcard>((json) => Flashcard.fromJson(json))
              .toList();
        });
        print(
          'DEBUG: Loaded ${_flashcards.length} cards from storage',
        ); // Log số lượng
        // Nếu list rỗng sau load, seed với initial
        if (_flashcards.isEmpty) {
          print('DEBUG: Storage rỗng, dùng initial'); // Log
          setState(() {
            _flashcards = List.from(widget.initialFlashcards);
          });
          _saveFlashcards(); // Lưu initial nếu chưa có
        }
      } else {
        // Lần đầu chạy, dùng initial
        print('DEBUG: Không có storage, dùng initial'); // Log
        setState(() {
          _flashcards = List.from(widget.initialFlashcards);
        });
        _saveFlashcards(); // Lưu ngay initial
      }
      // Reset index nếu cần (ưu tiên savedIndex)
      if (_flashcards.isNotEmpty) {
        _currentIndex = savedIndex ?? 0; // Dùng saved nếu có, fallback 0
        _currentIndex = _currentIndex % _flashcards.length; // Đảm bảo valid
        print('DEBUG: Set currentIndex = $_currentIndex'); // Log index
      }
    } catch (e) {
      print('DEBUG: Lỗi load: $e'); // Log lỗi
      // Fallback nếu lỗi load
      setState(() {
        _flashcards = List.from(widget.initialFlashcards);
      });
      _saveFlashcards();
      if (mounted) {
        // Kiểm tra mounted để tránh error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Lỗi load dữ liệu: $e. Đã dùng dữ liệu mặc định.'),
          ),
        );
      }
    }
    print('DEBUG: Kết thúc load flashcards.'); // Log end
  }

  // Hàm save flashcards vào SharedPreferences (với debug)
  Future<void> _saveFlashcards() async {
    print('DEBUG: Bắt đầu save flashcards...'); // Log
    try {
      final prefs = await SharedPreferences.getInstance();
      final List<Map<String, dynamic>> jsonList = _flashcards
          .map((card) => card.toJson())
          .toList();
      final String jsonString = json.encode(jsonList);
      await prefs.setString('flashcards', jsonString);
      await prefs.setInt('currentIndex', _currentIndex); // Lưu index hiện tại
      print(
        'DEBUG: Saved ${_flashcards.length} cards and index $_currentIndex',
      ); // Log
    } catch (e) {
      print('DEBUG: Lỗi save: $e'); // Log lỗi
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Lỗi lưu dữ liệu: $e')));
      }
    }
    print('DEBUG: Kết thúc save flashcards.'); // Log end
  }

  // Khởi tạo TTS (giữ nguyên)
  void _initTts() {
    _flutterTts = FlutterTts();
    _flutterTts.setLanguage("en-US");
    _flutterTts.setSpeechRate(0.5);
    _flutterTts.setPitch(1.0);
    _flutterTts.setVolume(1.0);
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isSpeaking = false;
      });
    });
    _flutterTts.setErrorHandler((msg) {
      setState(() {
        _isSpeaking = false;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Lỗi TTS: $msg')));
    });
  }

  // Hàm đọc thẻ hiện tại (giữ nguyên)
  Future<void> _speakCard() async {
    if (_flashcards.isEmpty) return;
    final currentCard = _flashcards[_currentIndex];
    String textToSpeak = '';
    if (_isFront) {
      _flutterTts.setLanguage("en-US");
      textToSpeak = currentCard.word;
    } else {
      _flutterTts.setLanguage("vi-VN");
      textToSpeak = '${currentCard.definition}. ';
      await _flutterTts.speak(textToSpeak); // Đọc definition trước
      await Future.delayed(const Duration(milliseconds: 500));
      _flutterTts.setLanguage("en-US");
      await _flutterTts.speak(currentCard.example); // Đọc example sau
      return; // Kết thúc để tránh lặp
    }
    setState(() {
      _isSpeaking = true;
    });
    await _flutterTts.speak(textToSpeak);
  }

  // Dừng TTS (giữ nguyên)
  Future<void> _stopTts() async {
    await _flutterTts.stop();
    setState(() {
      _isSpeaking = false;
    });
  }

  // Thêm một flashcard mới vào danh sách (cập nhật: await save)
  Future<void> _addFlashcard(Flashcard card) async {
    // Đổi thành async
    print('DEBUG: Thêm thẻ mới: ${card.word}'); // Log
    setState(() {
      _flashcards.add(card);
      // Chuyển ngay đến thẻ vừa tạo
      _currentIndex = _flashcards.length - 1;
      _isFront = true;
    });
    await _saveFlashcards(); // Await để đảm bảo save trước khi tiếp tục
    _stopTts(); // Fire-and-forget
    print('DEBUG: Đã thêm và lưu thẻ. Tổng: ${_flashcards.length}'); // Log
  }

  // Mở màn hình tạo thẻ mới (giữ nguyên)
  void _navigateToAddCardScreen() async {
    final newCard = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddFlashcardScreen()),
    );
    if (newCard != null && newCard is Flashcard) {
      await _addFlashcard(newCard); // Await để sync
    }
  }

  // Chuyển sang thẻ tiếp theo (thêm save optional)
  void _nextCard() {
    if (_flashcards.isEmpty) return;
    _stopTts(); // Fire-and-forget
    setState(() {
      _isFront = true;
      _currentIndex = (_currentIndex + 1) % _flashcards.length;
    });
    _saveFlashcards(); // Save index sau khi next (async, không block)
  }

  // Lật thẻ (giữ nguyên)
  void _flipCard() {
    if (_flashcards.isEmpty) return;
    _stopTts(); // Fire-and-forget
    setState(() {
      _isFront = !_isFront;
    });
  }

  // Chuyển về thẻ trước đó (thêm save optional)
  void _previousCard() {
    if (_flashcards.isEmpty) return;
    _stopTts(); // Fire-and-forget
    setState(() {
      _isFront = true;
      _currentIndex =
          (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
    });
    _saveFlashcards(); // Save index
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
      body: BackgroundContainer(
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
                        child: CardStack(color: const Color(0xFFFFCCBC)),
                      ),
                    ),
                  // Thẻ mờ phía sau (Stack effect 2 - Pastel Blue)
                  if (!isEmpty)
                    Transform.translate(
                      offset: const Offset(10, 8),
                      child: Opacity(
                        opacity: 0.8,
                        child: CardStack(color: const Color(0xFFB3E5FC)),
                      ),
                    ),
                  // Flashcard chính với hiệu ứng lật
                  if (currentCard != null)
                    FlashcardFlipper(
                      isFront: _isFront,
                      onTap: _flipCard,
                      front: CardContent(
                        title: currentCard.word,
                        subtitle: 'Chạm để xem định nghĩa',
                        isFront: true,
                      ),
                      back: CardContent(
                        title: currentCard.definition,
                        subtitle: 'Ví dụ: ${currentCard.example}',
                        isFront: false,
                      ),
                    )
                  else
                    const EmptyCardPlaceholder(), // Thẻ giả nếu danh sách rỗng
                ],
              ),
              // Các nút điều khiển tùy chỉnh
              const SizedBox(height: 60),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // Nút "Thẻ Trước"
                  CustomControlButton(
                    icon: Icons.arrow_back_ios_new_rounded,
                    label: 'Trước',
                    onPressed: _previousCard,
                    backgroundColor: colorScheme.primary.withOpacity(0.1),
                    iconColor: colorScheme.primary,
                    enabled: !isEmpty,
                  ),
                  // Nút "Lật Thẻ"
                  CustomControlButton(
                    icon: Icons.flip_rounded,
                    label: 'Lật Thẻ',
                    onPressed: _flipCard,
                    backgroundColor: colorScheme.secondary,
                    iconColor: Colors.white,
                    enabled: !isEmpty,
                  ),
                  // Nút "Đọc" (TTS)
                  CustomControlButton(
                    icon: _isSpeaking
                        ? Icons.stop_rounded
                        : Icons.volume_up_rounded,
                    label: _isSpeaking ? 'Dừng' : 'Đọc',
                    onPressed: !isEmpty
                        ? () {
                            if (_isSpeaking) {
                              _stopTts(); // Fire-and-forget
                            } else {
                              _speakCard(); // Fire-and-forget
                            }
                          }
                        : () {},
                    backgroundColor: _isSpeaking
                        ? Colors.red.withOpacity(0.2)
                        : colorScheme.primary.withOpacity(0.1),
                    iconColor: _isSpeaking ? Colors.red : colorScheme.primary,
                    enabled: !isEmpty,
                  ),
                  // Nút "Thẻ Tiếp"
                  CustomControlButton(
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

  @override
  void dispose() {
    _flutterTts.stop(); // Dọn dẹp TTS
    super.dispose();
  }
}
