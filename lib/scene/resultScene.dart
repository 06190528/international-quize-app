import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/logic/logic.dart';
import 'package:international_quize_app/scene/titleScene.dart';
import 'package:international_quize_app/widget/bannerButton.dart';

class ResultScene extends ConsumerWidget {
  ResultScene({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allAskedQuestionsList = ref.watch(askQuizListProvider);
    final userAnswerList = ref.watch(userAnswerListProvider);
    for (var userAnswer in userAnswerList) {
      print(userAnswer.id);
    }
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('結果発表', style: TextStyle(color: Colors.white)),
        backgroundColor: primaryColor,
      ),
      body: Container(
        color: primaryColor,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16.0),
                children: [
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(3),
                      2: FlexColumnWidth(3),
                    },
                    border: TableBorder.all(color: Colors.black),
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(color: Colors.white),
                        children: [
                          Container(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              '君の回答',
                              style: TextStyle(color: Colors.black),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              '正解',
                              style: TextStyle(color: Colors.black),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      ),
                      ...List<TableRow>.generate(
                        userAnswerList.length,
                        (index) => TableRow(
                          decoration: const BoxDecoration(color: Colors.white),
                          children: [
                            Theme(
                              data: ThemeData(
                                unselectedWidgetColor: Colors.black,
                                checkboxTheme: CheckboxThemeData(
                                  checkColor:
                                      MaterialStateProperty.all(Colors.black),
                                  fillColor: MaterialStateProperty.all(
                                      Colors.white), // 背景色
                                ),
                              ),
                              child: Checkbox(
                                value: userAnswerList[index].isCorrect,
                                onChanged: (value) {
                                  ref
                                      .read(userAnswerListProvider.notifier)
                                      .setIsCorrect(index, value!);
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                userAnswerList[index].answer,
                                style: const TextStyle(color: Colors.black),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                allAskedQuestionsList[index].answerText,
                                style: const TextStyle(color: Colors.black),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * 0.1,
              width: width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BannerButton(
                    onPressed: () {
                      for (var userAnswer in userAnswerList) {
                        ref
                            .read(userQuizDataListProvider.notifier)
                            .updateEbbinghausFlag(userAnswer);
                      }
                      setAllQuizzes(ref);
                      ref.read(userAnswerListProvider.notifier).clear();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => TitleScene()),
                      );
                    },
                    text: 'トップに戻る',
                    width: width * 0.35,
                  ),
                  SizedBox(width: width * 0.1), // 余白を追加
                  BannerButton(
                    onPressed: () {
                      for (var userAnswer in userAnswerList) {
                        ref
                            .read(userQuizDataListProvider.notifier)
                            .updateEbbinghausFlag(userAnswer);
                      }
                      setAllQuizzes(ref);
                      ref.read(userAnswerListProvider.notifier).clear();
                      Navigator.pop(context);
                    },
                    text: '学習を続ける',
                    width: width * 0.35,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
