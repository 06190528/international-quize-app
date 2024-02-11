import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/common/makeQuizData.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/scene/selectScene.dart';
import 'package:international_quize_app/widget/bannerButton.dart';

// タイトルシーンを表示するウィジェット
class TitleScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Center(
        child: Stack(
          fit: StackFit.expand, // この行を追加
          children: [
            Transform.scale(
              scale: 1.5, // 1より大きい値で拡大、1より小さい値で縮小
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/title.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Positioned(
              top: height * 0.3, // 上から50の位置に配置
              width: width, // 幅を画面幅に設定
              child: Dialog(
                insetPadding: const EdgeInsets.all(0), // Dialogのデフォルトパディングを削除
                backgroundColor: Color.fromARGB(255, 255, 255, 255),
                elevation: 5,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      BannerButton(
                          text: learningMode,
                          onPressed: () {
                            ref.read(quizModeProvider.state).state =
                                getQuizModeInt(learningMode);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => SelectScene()),
                            );
                          },
                          width: width / 2),
                      SizedBox(height: height / 20),
                      BannerButton(
                          text: testMode,
                          onPressed: () {
                            ref.read(quizModeProvider.state).state =
                                getQuizModeInt(testMode);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => SelectScene()),
                            );
                          },
                          width: width / 2),
                      SizedBox(height: height / 20),
                      BannerButton(
                          text: reviewMode,
                          onPressed: () {
                            ref.read(quizModeProvider.state).state =
                                getQuizModeInt(reviewMode);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => SelectScene()),
                            );
                          },
                          width: width / 2),
                      SizedBox(height: height / 20),
                      BannerButton(
                          text: memoryFixationMode,
                          onPressed: () {
                            ref.read(quizModeProvider.state).state =
                                getQuizModeInt(memoryFixationMode);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                  builder: (context) => SelectScene()),
                            );
                          },
                          width: width / 2),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
