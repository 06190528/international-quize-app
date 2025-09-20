import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/widget/ImageWIdget.dart';

class SelectQuizImageWidget extends ConsumerWidget {
  final List<String> optionList; // 画像のパスを含むリスト
  final String answerText;
  final String answerPath;
  final int quizId;
  final void Function(String userAnswer) onPressed;

  const SelectQuizImageWidget({
    Key? key,
    required this.optionList,
    required this.answerText,
    required this.answerPath,
    required this.quizId,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<String> allOptions = List.from(optionList);
    // 回答を含む選択肢のリストを確実にする
    if (!allOptions.contains(answerPath)) {
      allOptions.add(answerPath);
    }
    allOptions.shuffle(); // 選択肢をシャッフル

    return Card(
      elevation: 5,
      color: Colors.white,
      margin: const EdgeInsets.all(20),
      child: GridView.builder(
        itemCount: allOptions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 2,
          crossAxisSpacing: 10, // 水平方向のスペース
          mainAxisSpacing: 10, // 垂直方向のスペース
        ),
        padding: const EdgeInsets.all(20),
        itemBuilder: (context, index) {
          // 画像を表示するウィジェットを返す
          return InkWell(
            onTap: () {
              String sendText = allOptions[index];
              if (allOptions[index] == answerPath) {
                sendText = answerText;
              }
              onPressed(sendText);
            },
            child: ImageWidget(path: allOptions[index]),
          );
        },
      ),
    );
  }
}
