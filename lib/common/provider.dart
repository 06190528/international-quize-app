import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';

final correctQuizListProvider = StateProvider<List<Quiz>>((ref) => []);
final wrongQuizListProvider = StateProvider<List<Quiz>>((ref) => []);
final quizListProvider = StateProvider<List<Quiz>>((ref) => []);

final quizTypeProvider = StateProvider<int>((ref) => 0);
final quizModeProvider = StateProvider<int>((ref) => 0);

enum QuizType {
  selectTextFromImage, //国旗選ぶ
  selectImageFromText, //国名答える
  selectTextFromText, //問題作る
  writeTextFromImage, //国名答える
  writeTextFromText, //問題作る
}

class Quiz {
  QuizType type;
  DateTime? scheduledDate;
  String questionText;
  int? ebbinghausFlag;
  String answerText;
  int answerNUmber;

  Quiz({
    required this.type,
    this.scheduledDate,
    required this.questionText,
    this.ebbinghausFlag,
    required this.answerText,
    required this.answerNUmber,
  });
}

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
