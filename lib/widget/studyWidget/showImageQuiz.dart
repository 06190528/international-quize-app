import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/widget/ImageWIdget.dart';

class ShowQuizImage extends ConsumerWidget {
  final String imagePath;
  final String question;

  const ShowQuizImage({
    Key? key,
    required this.imagePath,
    required this.question,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
        margin: const EdgeInsets.all(20.0),
        color: Colors.white, // カードの背景色を白に設定
        elevation: 1, // 影の効果を追加
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0), // 角の丸みをつける
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                question,
                style: TextStyle(
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.black, // テキストの色を黒に設定
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Card(
                  color: Colors.white, // カードの背景色を白に設定
                  elevation: 1, // 影の効果を追加
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0), // 角の丸みをつける
                  ),
                  child: ImageWidget(path: imagePath),
                ),
              ),
            ),
          ],
        ));
  }
}
