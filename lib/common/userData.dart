import 'dart:async';
import 'dart:convert';
import 'package:json_annotation/json_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

@JsonSerializable()
class UserQuizData {
  int quizId;
  DateTime? scheduledDate;
  int ebbinghausFlag = 0;

  UserQuizData({
    required this.quizId,
    this.scheduledDate,
    required this.ebbinghausFlag,
  });

  Map<String, dynamic> toJson() {
    // ここで変換前のデータをログに出力
    final map = {
      'quizId': quizId,
      'scheduledDate': scheduledDate?.toIso8601String(),
      'ebbinghausFlag': ebbinghausFlag,
    };

    // print('toJson: $map');

    return map;
  }

  static UserQuizData fromJson(Map<String, dynamic> json) {
    // print('fromJson: $json');
    return UserQuizData(
      quizId: json['quizId'],
      scheduledDate: json['scheduledDate'] != null
          ? DateTime.parse(json['scheduledDate'])
          : null,
      ebbinghausFlag: json['ebbinghausFlag'],
    );
  }
}

// Future<List<UserQuizData>> getUserQuizData() async {
//   final SharedPreferences prefs = await SharedPreferences.getInstance();
//   final String? userQuizDataListJson = prefs.getString('userQuizDataList');
//   if (userQuizDataListJson != null) {
//     Iterable l = json.decode(userQuizDataListJson);
//     List<UserQuizData> userQuizDataList =
//         List<UserQuizData>.from(l.map((model) => UserQuizData.fromJson(model)));
//     return userQuizDataList;
//   } else {
//     // データが存在しない場合は初期化して保存
//     List<UserQuizData> userQuizDataList = [];
//     saveUserQuizData(userQuizDataList); // 初期データを保存
//     return userQuizDataList;
//   }
// }

// Future<void> saveUserQuizData(List<UserQuizData> data) async {
//   final SharedPreferences prefs = await SharedPreferences.getInstance();
//   String encodedData = json.encode(data.map((e) => e.toJson()).toList());
//   await prefs.setString('userQuizDataList', encodedData);
// }
