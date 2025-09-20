import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/common/customClass.dart';

String getQuizModeText(int mode) {
  switch (mode) {
    case 0:
      return learningMode;
    case 1:
      return testMode;
    case 2:
      return reviewMode;
    case 3:
      return memoryFixationMode;
    default:
      return '';
  }
}

int getQuizModeInt(String mode) {
  switch (mode) {
    case learningMode:
      return 0;
    case testMode:
      return 1;
    case reviewMode:
      return 2;
    case memoryFixationMode:
      return 3;
    default:
      return 0;
  }
}

QuizType getQuizType(String quizType) {
  switch (quizType) {
    case 'selectTextFromImage':
      return QuizType.selectTextFromImage;
    case 'selectImageFromText':
      return QuizType.selectImageFromText;
    case 'writeTextFromImage':
      return QuizType.writeTextFromImage;
    case 'selectTextFromText':
      return QuizType.selectTextFromText;
    case 'writeTextFromText':
      return QuizType.writeTextFromText;
    default:
      return QuizType.selectTextFromImage;
  }
}
