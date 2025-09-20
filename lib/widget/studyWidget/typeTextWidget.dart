import 'package:flutter/material.dart';
import 'package:international_quize_app/common/const.dart';

class TypeTextQuizWidget extends StatefulWidget {
  final void Function(String) onSubmitted;

  const TypeTextQuizWidget({Key? key, required this.onSubmitted})
      : super(key: key);

  @override
  _TypeTextQuizWidgetState createState() => _TypeTextQuizWidgetState();
}

class _TypeTextQuizWidgetState extends State<TypeTextQuizWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _controller,
        decoration: InputDecoration(
          labelText: 'Your Answer',
          border: OutlineInputBorder(),
          suffixIcon: IconButton(
            icon: Icon(Icons.send),
            onPressed: () {
              // ボタンが押された時にテキストを送信
              widget.onSubmitted(_controller.text);
              _controller.clear(); // テキストフィールドをクリア
            },
          ),
        ),
        onSubmitted: (String value) {
          // キーボードの送信/完了ボタンが押された時にテキストを送信
          widget.onSubmitted(value);
          print('value: $value');
          _controller.clear(); // テキストフィールドをクリア
        },
        keyboardType: TextInputType.text, // キーボードタイプをテキストに設定
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // コントローラのリソースを解放
    super.dispose();
  }
}
