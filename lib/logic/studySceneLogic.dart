import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/customClass.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/logic/audio.dart';
import 'package:international_quize_app/scene/resultScene.dart';
import 'package:international_quize_app/widget/studyWidget/showCorrectOrNotDialog.dart';

Future<void> setAnswerAndGoNext(
    String userAnswer, int quizId, WidgetRef ref, BuildContext context) async {
  final nowQuizNumber = ref.watch(nowQuizCountProvider);
  final bool isCorrect =
      userAnswer == ref.read(askQuizListProvider)[nowQuizNumber].answerText;
  ref
      .read(userAnswerListProvider.notifier)
      .state
      .add(Answer(id: quizId, answer: userAnswer, isCorrect: isCorrect));

  String soundPath = isCorrect ? 'sounds/correct.mp3' : 'sounds/incorrect.mp3';
  CustomAudioPlayer().playAndDisposeOnComplete(soundPath);

  // showDialogの呼び出しを修正
  showDialog(
    context: context,
    builder: (BuildContext context) {
      // ShowCorrectOrNotDialogウィジェットを返す
      return ShowCorrectOrNotDialog(onPressed: () {
        Navigator.of(context).pop(); // ダイアログを閉じる
        if (ref.read(askQuizListProvider).length - 1 >
            ref.read(nowQuizCountProvider.state).state) {
          ref.read(nowQuizCountProvider.state).state++;
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => ResultScene()),
          );
        }
      });
    },
  );
}

void createOptionList() {}
