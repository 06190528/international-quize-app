// set_study_scene_main_widget.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/common/customClass.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/logic/customClassLogic.dart';
import 'package:international_quize_app/logic/logic.dart';
import 'package:international_quize_app/logic/studySceneLogic.dart';
import 'package:international_quize_app/widget/studyWidget/selectImageWidget.dart';
import 'package:international_quize_app/widget/studyWidget/selectTextWidget.dart';
import 'package:international_quize_app/widget/studyWidget/showImageQuiz.dart';
import 'package:international_quize_app/widget/studyWidget/showTextQuiz.dart';
import 'package:international_quize_app/widget/studyWidget/typeTextWidget.dart';

class SetStudySceneMainWidget extends ConsumerWidget {
  const SetStudySceneMainWidget({
    Key? key,
  }) : super(key: key);
  Widget build(BuildContext context, WidgetRef ref) {
    final nowQuizNumber = ref.watch(nowQuizCountProvider);
    final numberOfQuizzes = ref.watch(numberOfQuizzesProvider);
    final mode = ref.watch(quizModeProvider);
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(
        title: Row(
          children: [
            Text(getQuizModeText(mode)),
            Text(' (${nowQuizNumber + 1} / ${numberOfQuizzes})'),
          ],
        ),
      ),
      body: const SetStudySceneQuizWidget(),
    );
  }
}

class SetStudySceneQuizWidget extends ConsumerWidget {
  const SetStudySceneQuizWidget({
    Key? key,
  }) : super(key: key);
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studyList = ref.watch(askQuizListProvider);
    final quizNum = ref.watch(nowQuizCountProvider);
    final nowQuiz = studyList[quizNum];
    final answerImagePath = 'assets/images/countries/${nowQuiz.answerText}.png';
    final question = nowQuiz.questionText;
    final quizType = nowQuiz.type;
    List<String> optionList = setOptionList(nowQuiz.optionList, quizType);
    final answer = nowQuiz.answerText;
    final quizId = nowQuiz.id;
    return Column(
      children: [
        if (quizType == QuizType.selectTextFromImage) ...[
          Expanded(
            flex: 1,
            child:
                ShowQuizImage(imagePath: answerImagePath, question: question),
          ),
          Expanded(
            flex: 1,
            child: SelectQuizTextWidget(
              optionList: optionList,
              quizId: quizId,
              answer: answer,
              onPressed: (userAnswer) =>
                  setAnswerAndGoNext(userAnswer, quizId, ref, context),
            ),
          ),
        ] else if (quizType == QuizType.selectImageFromText) ...[
          Expanded(
            flex: 1,
            child: ShowQuizText(question: question),
          ),
          Expanded(
            flex: 1,
            child: SelectQuizImageWidget(
              optionList: optionList,
              quizId: quizId,
              answerText: answer,
              answerPath: answerImagePath,
              onPressed: (userAnswer) =>
                  setAnswerAndGoNext(userAnswer, quizId, ref, context),
            ),
          ),
        ] else if (quizType == QuizType.writeTextFromImage) ...[
          Expanded(
            flex: 1,
            child:
                ShowQuizImage(question: question, imagePath: answerImagePath),
          ),
          Expanded(
            flex: 1,
            child: TypeTextQuizWidget(
              onSubmitted: (String userAnswer) {
                setAnswerAndGoNext(userAnswer, quizId, ref, context);
              },
            ),
          ),
        ]
      ],
    );
  }
}
