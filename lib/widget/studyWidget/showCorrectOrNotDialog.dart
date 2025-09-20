import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/customClass.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/widget/ImageWIdget.dart';
import 'package:international_quize_app/widget/bannerButton.dart';

class ShowCorrectOrNotDialog extends ConsumerWidget {
  final void Function() onPressed;

  const ShowCorrectOrNotDialog({
    Key? key,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final nowQuizNumber = ref.watch(nowQuizCountProvider);
    final nowQuiz = ref.watch(askQuizListProvider)[nowQuizNumber];
    final nowQuizType = nowQuiz.type;
    final String correctAnswer = nowQuiz.answerText;
    final bool isCorrect = ref
        .read(userAnswerListProvider.notifier)
        .state[nowQuizNumber]
        .isCorrect;
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    String correctAnswerPath = 'assets/images/countries/$correctAnswer';

    // 正解時のアイコンと色、不正解時のアイコンと色を設定
    final icon = isCorrect ? Icons.check_circle : Icons.cancel;
    final color = isCorrect ? Colors.green : Colors.red;

    return Dialog(
      backgroundColor: const Color.fromARGB(0, 255, 255, 255), // ダイアログの背景色を透明に
      child: Column(
        children: [
          SizedBox(
            height: height * 0.4,
            width: width * 0.8,
            child: Expanded(
              flex: 1,
              child: Icon(
                icon,
                size: width * 0.7, // アイコンのサイズ
                color: color, // アイコンの色
              ),
            ),
          ),
          SizedBox(
            width: width * 0.8,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min, // 子のサイズに応じてサイズを調整
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          isCorrect ? "正解!" : "不正解",
                          style: TextStyle(fontSize: 24, color: color),
                        ),
                        if (!isCorrect) ...[
                          Text(
                            "正解は",
                            style: TextStyle(fontSize: 20, color: Colors.black),
                          ),
                          if (nowQuizType == QuizType.selectImageFromText) ...[
                            ImageWidget(path: correctAnswerPath),
                          ] else ...[
                            Text(
                              correctAnswer,
                              style:
                                  TextStyle(fontSize: 25, color: Colors.black),
                            )
                          ]
                        ],
                      ],
                    ),
                  ),
                  BannerButton(
                      text: '次へ', onPressed: onPressed, width: width * 0.4),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
