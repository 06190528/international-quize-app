import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectQuizTextWidget extends ConsumerWidget {
  final List<String> optionList;
  final String answer;
  final int quizId;
  final void Function(String userAnswer) onPressed;

  const SelectQuizTextWidget({
    Key? key,
    required this.optionList,
    required this.answer,
    required this.quizId,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    List<String> allOptions = List.from(optionList);
    if (!allOptions.contains(answer)) {
      allOptions.add(answer);
    }
    allOptions.shuffle();

    return Card(
      elevation: 5,
      color: Colors.white,
      margin: const EdgeInsets.all(20),
      child: GridView.builder(
        shrinkWrap: true, // GridViewの高さを内容に合わせる
        physics: NeverScrollableScrollPhysics(), // カード内でのスクロールを無効化
        itemCount: allOptions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 1行に2つのアイテム
          childAspectRatio: 2, // アイテムの縦横比
          crossAxisSpacing: 10, // 水平方向のスペース
          mainAxisSpacing: 10, // 垂直方向のスペース
        ),
        padding: const EdgeInsets.all(20),
        itemBuilder: (context, index) {
          return ElevatedButton(
            onPressed: () {
              onPressed(allOptions[index]);
            },
            child: Text(allOptions[index]),
          );
        },
      ),
    );
  }
}
