import 'package:flutter/material.dart';
import 'package:international_quize_app/widget/doubleText.dart';

class BannerButton extends StatelessWidget {
  final String text;
  final void Function()? onPressed;
  final double? width;

  const BannerButton({
    super.key,
    required this.text,
    required this.onPressed,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    // 実際に使用する幅を計算
    final actualWidth =
        width ?? MediaQuery.of(context).size.width / 2; // widthがnullならデバイス幅を使用
    final actualHeight = actualWidth / 4; // 縦横比に基づいて高さを計算
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      width: actualWidth,
      height: actualHeight,
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(10), // 角丸設定
        border: Border.all(
          color: Colors.black, // 枠線の色
          width: 2, // 枠線の太さ
        ),
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white, backgroundColor: Colors.transparent,
          elevation: 0, // 影をなくす
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.all(0),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            FittedBox(
              fit: BoxFit.scaleDown, // 子が小さい場合はそのまま、大きい場合は縮小
              child: DoubleText(
                text: text,
                fontSize: actualHeight * 0.35, // 基本サイズ
                insideColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
