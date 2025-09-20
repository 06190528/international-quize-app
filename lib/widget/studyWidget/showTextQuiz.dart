import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ImageQuiz ウィジェットの定義
class ShowQuizText extends ConsumerWidget {
  final String question;

  // コンストラクタで imagePath と question を受け取る
  const ShowQuizText({Key? key, required this.question}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.all(20.0),
      color: Colors.white, // カードの背景色を白に設定
      elevation: 1, // 影の効果を追加
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), // 角の丸みをつける
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Text(
            question,
            textAlign: TextAlign.center, // テキスト自体の中央揃えを指定
            style: const TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: Colors.black),
          ),
        ),
      ),
    );
  }
}
