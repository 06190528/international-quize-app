import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/common/customClass.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/common/userData.dart';
import 'package:international_quize_app/logic/customClassLogic.dart';

Future<void> setAllQuizzes(WidgetRef ref) async {
  final List<JsonQuiz> allJsonQuizzes = await fetchAllJsonQuizzes();
  final List<UserQuizData> allLocalUserQuizData =
      ref.read(userQuizDataListProvider.notifier).state;

  for (int i = 0; i < allJsonQuizzes.length; i++) {
    int index = allJsonQuizzes[i].id;
    String questionText = allJsonQuizzes[i].question;
    QuizType quizType = allJsonQuizzes[i].quizType;

    List<String> optionList = allJsonQuizzes[i].optionList;
    String answer = allJsonQuizzes[i].answer;

    // localUserDataの取得を試みる
    final localUserData = allLocalUserQuizData
        .firstWhere((element) => element.quizId == index, orElse: () {
      print("not found");
      final newUserQuizData =
          UserQuizData(quizId: index, ebbinghausFlag: 0, scheduledDate: null);
      ref
          .read(userQuizDataListProvider.notifier)
          .addUserQuizData(newUserQuizData);
      return newUserQuizData; // 新しく追加されたUserQuizDataを返す
    });
    if (i < 10) {
      print(localUserData.ebbinghausFlag);
    }
    ref.read(allQuizListProvider.state).state.add(Quiz(
          id: index,
          type: quizType,
          scheduledDate: localUserData.scheduledDate == null
              ? null
              : localUserData.scheduledDate,
          questionText: questionText,
          ebbingHausFlag: localUserData.ebbinghausFlag,
          answerText: answer,
          optionList: optionList,
        ));
  }
  await separateQuizzesByQuizMode(ref);
  await Future.delayed(Duration(seconds: 2));
}

Future<List<JsonQuiz>> fetchAllJsonQuizzes() async {
  final String response =
      await rootBundle.loadString('assets/data/quizzes.json');
  final data = json.decode(response) as List;
  final List<JsonQuiz> quizzes =
      data.map((json) => JsonQuiz.fromJson(json)).toList();
  return quizzes;
}

Future<void> separateQuizzesByQuizMode(WidgetRef ref) async {
  final List<Quiz> allQuizzes = ref.read(allQuizListProvider.state).state;
  if (allQuizzes.isEmpty) return;
  for (var quiz in allQuizzes) {
    final scheduledDate = quiz.scheduledDate;
    int ebbingHausFlag = quiz.ebbingHausFlag!;
    if (scheduledDate != null) {
      if (quiz.ebbingHausFlag != null) {
        if (ebbingHausFlag == 1) {
          //復習モード
          addQuizToMap(getQuizModeInt(reviewMode), quiz, ref);
        } else if (ebbingHausFlag >= 2) {
          if (checkEbbingHausFlag(ebbingHausFlag, scheduledDate))
            addQuizToMap(getQuizModeInt(memoryFixationMode), quiz, ref);
        }
      }
    } else {
      //学習モード
      addQuizToMap(getQuizModeInt(learningMode), quiz, ref);
    }
  }
  //テストモード
  ref.read(separatedQuizMapListProvider.state).state[getQuizModeInt(testMode)] =
      allQuizzes;
}

void addQuizToMap(int key, Quiz quiz, WidgetRef ref) {
  final map = ref.read(separatedQuizMapListProvider.state).state;
  // キーが既に存在する場合はリストにQuizを追加
  if (map.containsKey(key)) {
    ref.read(separatedQuizMapListProvider.state).state[key]!.add(quiz);
  } else {
    // キーが存在しない場合は新しいリストを作成してQuizを追加
    ref.read(separatedQuizMapListProvider.state).state[key] = [quiz];
  }
}

setAskQuizData(WidgetRef ref) {
  int numberOfQuizzes = ref.read(numberOfQuizzesProvider);
  int quizMode = ref.read(quizModeProvider.state).state;
  var quizMap = ref.read(separatedQuizMapListProvider.state).state;
  List<Quiz> askQuizList = [];
  var quizList = quizMap[quizMode];
  if (quizList != null) {
    //numberOfQuizzesの数だけクイズを取得
    for (int i = 0; i < numberOfQuizzes; i++) {
      askQuizList.add(quizList[i + 0]);
    }
  }
  ref.read(askQuizListProvider.state).state = askQuizList;
}

List<String> setOptionList(List<String> optionList, QuizType quizType) {
  optionList.shuffle(); // 選択肢をシャッフル
  //三つ追加する
  List<String> returnOptionList = optionList.sublist(0, 5);
  switch (quizType) {
    case QuizType.selectImageFromText:
      returnOptionList = [
        for (var option in returnOptionList)
          "assets/images/countries/${option}.png"
      ];
    case QuizType.writeTextFromImage:
    case QuizType.selectTextFromText:
    case QuizType.writeTextFromText:
    case QuizType.selectTextFromImage:
  }
  return returnOptionList;
}

bool checkEbbingHausFlag(int ebbingHausFlag, DateTime scheduledDate) {
  bool isQuestion = false;
  switch (ebbingHausFlag) {
    case 1:
      if (scheduledDate.isBefore(DateTime.now())) {
        isQuestion = true;
      }
      break;
    case 2:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(hours: 1)))) {
        isQuestion = true;
      }
      break;
    case 3:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(days: 1)))) {
        isQuestion = true;
      }
      break;
    case 4:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(days: 3)))) {
        isQuestion = true;
      }
      break;
    case 5:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(days: 7)))) {
        isQuestion = true;
      }
      break;
    case 6:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(days: 14)))) {
        isQuestion = true;
      }
      break;

    case 7:
      if (scheduledDate.isBefore(DateTime.now().subtract(Duration(days: 30)))) {
        isQuestion = true;
      }
      break;

    case 8:
      if (scheduledDate
          .isBefore(DateTime.now().subtract(Duration(days: 180)))) {
        isQuestion = true;
      }
      break;
  }
  return isQuestion;
}
