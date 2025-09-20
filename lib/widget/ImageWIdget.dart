import 'package:flutter/material.dart';

class ImageWidget extends StatelessWidget {
  final String path;

  const ImageWidget({Key? key, required this.path}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.0), // 画像の角を丸くする
      child: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 5), // 黒い線で囲む
            borderRadius: BorderRadius.circular(10.0), // 角を丸くする
          ),
          child: AspectRatio(
            aspectRatio: 2 / 1,
            child: Image.asset(
              path,
              fit: BoxFit.cover, // BoxFit.containからBoxFit.coverに変更してみる
            ),
          )),
    );
  }
}
