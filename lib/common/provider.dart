import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/customClass.dart';
import 'package:international_quize_app/common/userData.dart';

final allQuizListProvider = StateProvider<List<Quiz>>((ref) => []);
final askQuizListProvider = StateProvider<List<Quiz>>((ref) => []);
final userAnswerListProvider =
    StateNotifierProvider<UserAnswerListNotifier, List<Answer>>(
        (ref) => UserAnswerListNotifier());
final userQuizDataListProvider =
    StateNotifierProvider<UserQuizDataNotifier, List<UserQuizData>>(
  (ref) => UserQuizDataNotifier(),
);

final separatedQuizMapListProvider =
    StateProvider<Map<int, List<Quiz>>>((ref) => {});
final nowQuizCountProvider = StateProvider<int>((ref) => 0);
//出題数
final numberOfQuizzesProvider = StateProvider<int>((ref) => 0);

final quizModeProvider = StateProvider<int>((ref) => 0);
