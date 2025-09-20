import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/provider.dart';
import 'package:international_quize_app/logic/logic.dart';
import 'package:international_quize_app/scene/studyScene.dart';

class SelectScene extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Theme.of(context).primaryColor,
        title: Text('問題数を選択してください'),
      ),
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('${(index + 1) * 10}問'),
            onTap: () {
              ref.read(nowQuizCountProvider.state).state = 0;
              ref.read(numberOfQuizzesProvider.state).state = (index + 1) * 10;
              setAskQuizData(ref);
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => StudyScene(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
