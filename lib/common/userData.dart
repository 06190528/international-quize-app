import 'package:international_quize_app/common/provider.dart';

class UserQuizData {
  int quizId;
  QuizType type;
  DateTime? scheduledDate;
  int? ebbinghausFlag;
  UserQuizData({
    required this.quizId,
    required this.type,
    this.scheduledDate,
    this.ebbinghausFlag,
  });
}

void SaveUserQuizDataTolocal() {}
