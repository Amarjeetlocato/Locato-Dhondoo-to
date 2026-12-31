import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OCRService {
  TextRecognizer _textRecognizer =
      TextRecognizer(script: TextRecognitionScript.latin);
  TextRecognitionScript _currentScript = TextRecognitionScript.latin;

  Future<String> recognizeText(String imagePath,
      {TextRecognitionScript? script}) async {
    if (script != null && script != _currentScript) {
      await _textRecognizer.close();
      _textRecognizer = TextRecognizer(script: script);
      _currentScript = script;
    }

    final inputImage = InputImage.fromFilePath(imagePath);
    final RecognizedText recognizedText =
        await _textRecognizer.processImage(inputImage);
    return recognizedText.text;
  }

  void dispose() {
    _textRecognizer.close();
  }
}

final ocrServiceProvider = Provider<OCRService>((ref) {
  final service = OCRService();
  ref.onDispose(() => service.dispose());
  return service;
});
