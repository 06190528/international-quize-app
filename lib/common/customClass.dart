import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/userData.dart';
import 'package:international_quize_app/logic/customClassLogic.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Answer {
  int id;
  String answer;
  bool isCorrect;
  Answer({required this.id, required this.answer, required this.isCorrect});
}

class Quiz {
  int id;
  QuizType type;
  DateTime? scheduledDate;
  String questionText;
  int? ebbingHausFlag;
  String answerText;
  int? answerNUmber;
  List<String> optionList;

  Quiz({
    required this.id,
    required this.type,
    this.scheduledDate,
    required this.questionText,
    this.ebbingHausFlag,
    required this.answerText,
    this.answerNUmber,
    required this.optionList,
  });
}

class JsonQuiz {
  int id;
  String question;
  QuizType quizType;
  String answer;
  List<String> optionList;

  JsonQuiz(
      {required this.id,
      required this.question,
      required this.quizType,
      required this.answer,
      required this.optionList});

  factory JsonQuiz.fromJson(Map<String, dynamic> json) {
    return JsonQuiz(
        id: json['id'],
        question: json['question'],
        quizType: getQuizType(json['quizType']),
        answer: json['answer'],
        optionList: List<String>.from(json['optionList']));
  }
}

enum QuizType {
  selectTextFromImage, //国旗選ぶ
  selectImageFromText, //国名答える
  writeTextFromImage, //国名答える
  selectTextFromText, //問題作る
  writeTextFromText, //問題作る
}

// StateNotifierを継承したUserAnswerListNotifierクラス
class UserAnswerListNotifier extends StateNotifier<List<Answer>> {
  UserAnswerListNotifier() : super([]);

  // リスト内の特定の回答のisCorrectプロパティを更新するメソッド
  void setIsCorrect(int index, bool isCorrect) {
    // リストの該当する回答を更新
    state[index].isCorrect = isCorrect;
    // StateNotifierの状態を更新するために新しいリストを代入
    state = [...state];
  }

  void clear() {
    state = [];
  }
}

class UserQuizDataNotifier extends StateNotifier<List<UserQuizData>> {
  UserQuizDataNotifier() : super([]) {
    _loadFromLocalStorage();
  }

  Future<void> _loadFromLocalStorage() async {
    print('_loadFromLocalStorage');
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString('userQuizDataList');
    print('_loadFromLocalStorageJsonString: $jsonString');
    if (jsonString != null) {
      // print('jsonString != null');
      final List<dynamic> jsonList = jsonDecode(jsonString);
      state =
          jsonList.map((jsonItem) => UserQuizData.fromJson(jsonItem)).toList();
      // for (var data in state) {
      //   print('data: ${data.ebbinghausFlag}');
      // }
    }
  }

  void addUserQuizData(UserQuizData data) {
    state = [...state, data];
    _saveToLocalStorage();
  }

  void updateEbbinghausFlag(Answer userAnswer) {
    int quizId = userAnswer.id;
    int index = state.indexWhere((element) => element.quizId == quizId);
    if (index != -1) {
      UserQuizData userQuizData = state[index];

      if (userAnswer.isCorrect) {
        userQuizData.ebbinghausFlag++;
      } else {
        userQuizData.ebbinghausFlag--;
      }
      state = List.from(state)..[index] = userQuizData;
      _saveToLocalStorage();
    } else {
      print('指定されたquizIdのUserQuizDataが見つかりません: $quizId');
    }
  }

  void _updateUserQuizData(UserQuizData data) {
    // print('updateUserQuizData');
    int quizId = data.quizId;
    if (state.any((element) => element.quizId == quizId)) {
      state.removeWhere((element) => element.quizId == quizId);
    }
    state.add(data);

    _saveToLocalStorage();
  }

  Future<void> _saveToLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(state.map((e) => e.toJson()).toList());
    // print('_saveToLocalStorageJsonString: $jsonString');
    await prefs.setString('userQuizDataList', jsonString);
  }
}

class Option {
  List<String> animalOptions = ["ライオン", "竜", "牛", "ビクーニャ", "へび"];
  List<String> plantOptions = [
    "菩提樹",
    "杉",
    "オリーブ",
    "ヤシの木",
    "月桂樹",
    "かしわの木",
    "パンヤの木",
    "シダの葉",
    "ナツメグ",
    "カエデ",
    "サボテン",
    "サトウキビ",
    "バナナ",
    "ココア"
  ];
  List<String> crown = [
    "わし",
    "双頭わし",
    "三色海わし",
    "ホオジロカンムリヅル",
    "ゴクラクチョウ(極楽鳥)",
    "ケツァール",
    "グンカンチョウ(軍艦鳥)",
    "ミカドボウシインコ",
    "コンドル",
    "アンデスコンドル",
    "ハト",
  ];

  List<String> color = ["黄色", "赤", "青", "緑", "紫", "黒", "白", "オレンジ色"];
}

class Except {
  List<String> lion = ["スリランカ", "パラグアイ", "スペイン", 'フィジー', "モンテネグロ"];
  List<String> cow = ["モルドバ", "アンドラ公国"];
  List<String> olive = ["キプロス", "エリトリア", "パラグアイ", "ベネズエラ"];
  List<String> palmTree = [
    "ハイチ",
    "パラグアイ",
    "ベネズエラ",
    "ペルー",
    "ボリビア",
    "エクアドル",
    "ドミニカ共和国",
    "",
  ];
  List<String> laurel = [
    "エルサルバドル",
    "ベリーズ",
    "グアテマラ",
    "ペルー",
    "ボリビア",
    "エクアドル",
    "ドミニカ共和国",
    "サンマリノ",
    "メキシコ",
  ];
  List<String> oakTree = ["サンマリノ", "メキシコ"];
  List<String> cactus = ["メキシコ", "フィジー"];
  List<String> sun = [
    "カザフスタン",
    "キルギス",
    "ネパール",
    "",
    "",
    "",
    "",
    "",
    "",
    "",
  ];
}
