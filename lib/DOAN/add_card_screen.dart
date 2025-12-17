import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:translator/translator.dart'; // Import package translator (version ^0.1.7)
import 'package:flutter_application_1/DOAN/main.dart';
import 'package:flutter_application_1/DOAN/home_page.dart'; // Để import BackgroundContainer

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

  bool _isLoading = false;
  bool _isTranslating = false;
  bool _enableTranslation = true; // Checkbox để bật/tắt dịch
  String? _errorMessage;

  // Khởi tạo Translator instance với timeout
  final GoogleTranslator _translator = GoogleTranslator();

  @override
  void dispose() {
    _wordController.dispose();
    _definitionController.dispose();
    _exampleController.dispose();
    super.dispose();
  }

  // Hàm gọi API để lấy dữ liệu từ vựng (giữ nguyên)
  Future<void> _fetchWordData(String word) async {
    if (word.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await http
          .get(
            Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/$word'),
          )
          .timeout(const Duration(seconds: 10)); // Timeout cho Dictionary

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        if (data.isNotEmpty) {
          final entry = data[0] as Map<String, dynamic>;
          final meanings = entry['meanings'] as List<dynamic>;
          if (meanings.isNotEmpty) {
            final firstMeaning = meanings[0] as Map<String, dynamic>;
            final definition =
                firstMeaning['definitions']?[0]['definition'] ??
                'Không có định nghĩa.';

            // Lấy ví dụ nếu có
            String example = '';
            final examples = firstMeaning['definitions']?[0]['example'];
            if (examples != null) {
              example = examples.toString();
            } else {
              example = 'Không có ví dụ. Hãy thêm thủ công nếu cần.';
            }

            // Set ví dụ trước
            setState(() {
              _exampleController.text = example;
            });

            // Nếu bật dịch, thì dịch definition
            if (_enableTranslation) {
              await _translateAndSetDefinition(definition);
            } else {
              // Giữ nguyên tiếng Anh nếu tắt dịch
              setState(() {
                _definitionController.text = definition;
              });
            }
          }
        } else {
          _showError('Từ "$word" không được tìm thấy trong từ điển.');
        }
      } else {
        _showError('Lỗi khi lấy dữ liệu: ${response.statusCode}');
      }
    } catch (e) {
      _showError('Lỗi kết nối: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Hàm dịch text sang tiếng Việt (cải tiến: split thành câu ngắn để tránh garbled)
  Future<void> _translateAndSetDefinition(String englishText) async {
    setState(() {
      _isTranslating = true;
    });

    try {
      // Split text thành các câu ngắn (dựa trên '.' hoặc ';')
      final sentences = _splitIntoSentences(englishText);
      List<String> translatedSentences = [];

      for (String sentence in sentences) {
        if (sentence.trim().isNotEmpty) {
          // Dịch từng câu với timeout
          final translation = await _translator
              .translate(sentence.trim(), from: 'en', to: 'vi')
              .timeout(const Duration(seconds: 5));
          translatedSentences.add(translation.text);
        }
      }

      // Join lại thành definition đầy đủ
      final fullTranslation = translatedSentences.join('. ').trim();
      setState(() {
        _definitionController.text = fullTranslation.isEmpty
            ? englishText
            : fullTranslation;
      });
    } catch (e) {
      // Retry 1 lần nếu lỗi
      try {
        await Future.delayed(const Duration(milliseconds: 500));
        final translation = await _translator
            .translate(englishText, from: 'en', to: 'vi')
            .timeout(const Duration(seconds: 10));
        setState(() {
          _definitionController.text = translation.text;
        });
      } catch (retryError) {
        // Fallback cuối: Giữ nguyên tiếng Anh
        setState(() {
          _definitionController.text = englishText;
        });
        _showError(
          'Không thể dịch định nghĩa (sử dụng bản tiếng Anh): $e. Hãy thử lại hoặc tắt tùy chọn dịch.',
        );
      }
    } finally {
      setState(() {
        _isTranslating = false;
      });
    }
  }

  // Hàm hỗ trợ: Split text thành sentences
  List<String> _splitIntoSentences(String text) {
    // Split bằng '.' hoặc ';' và trim
    return text
        .replaceAll(';', '.') // Thay ';' bằng '.' để dễ split
        .split('.')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
  }

  void _showError(String message) {
    setState(() {
      _errorMessage = message;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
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
      body: BackgroundContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text(
                  'Nhập từ vựng và nhấn "Tìm kiếm" để tự động lấy định nghĩa!',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF455A64),
                  ),
                ),
                const SizedBox(height: 16),
                // Checkbox bật/tắt dịch
                Row(
                  children: [
                    Checkbox(
                      value: _enableTranslation,
                      onChanged: (value) {
                        setState(() {
                          _enableTranslation = value ?? true;
                        });
                      },
                    ),
                    const Text(
                      'Dịch định nghĩa sang tiếng Việt (tự động)',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Trường nhập TỪ VỰNG (Word) + Nút Tìm kiếm
                _buildWordFieldWithSearch(
                  controller: _wordController,
                  colorScheme: colorScheme,
                ),
                const SizedBox(height: 24),

                // Trường nhập ĐỊNH NGHĨA (Definition)
                _buildTextFormField(
                  controller: _definitionController,
                  labelText: _enableTranslation
                      ? 'Định Nghĩa (DEFINITION - Tiếng Việt)'
                      : 'Định Nghĩa (DEFINITION - Tiếng Anh)',
                  hintText:
                      'Sẽ được tự động điền ${_enableTranslation ? 'và dịch ' : ''}sau khi tìm kiếm.',
                  icon: Icons.text_fields,
                  maxLines: 3,
                  colorScheme: colorScheme,
                  required: true,
                  enabled: !_isLoading && !_isTranslating,
                  suffix: _isTranslating
                      ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
                const SizedBox(height: 24),

                // Trường nhập VÍ DỤ (Example)
                _buildTextFormField(
                  controller: _exampleController,
                  labelText: 'Ví Dụ (EXAMPLE)',
                  hintText: 'Sẽ được tự động điền nếu API có dữ liệu.',
                  icon: Icons.lightbulb_outline,
                  maxLines: 2,
                  colorScheme: colorScheme,
                  required: false,
                  enabled: !_isLoading,
                ),
                const SizedBox(height: 40),

                // Nút LƯU THẺ
                ElevatedButton(
                  onPressed: _isLoading || _isTranslating ? null : _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: _isLoading || _isTranslating
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'LƯU THẺ HỌC',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget tùy chỉnh cho trường Word + Nút Tìm kiếm (giữ nguyên)
  Widget _buildWordFieldWithSearch({
    required TextEditingController controller,
    required ColorScheme colorScheme,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: controller,
          enabled: !_isLoading,
          decoration: InputDecoration(
            labelText: 'Từ Vựng (WORD)',
            hintText: 'Ví dụ: Serendipity',
            prefixIcon: Icon(Icons.sort_by_alpha, color: colorScheme.primary),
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
            suffixIcon: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : IconButton(
                    icon: const Icon(Icons.search),
                    onPressed: _isLoading
                        ? null
                        : () => _fetchWordData(controller.text),
                  ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Từ vựng không được để trống.';
            }
            return null;
          },
          onFieldSubmitted: (value) => _fetchWordData(value),
        ),
        if (_errorMessage != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              _errorMessage!,
              style: TextStyle(color: Colors.red, fontSize: 14),
            ),
          ),
      ],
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
    bool enabled = true,
    Widget? suffix,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      enabled: enabled,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,
        prefixIcon: Icon(icon, color: colorScheme.primary),
        suffixIcon: suffix,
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
