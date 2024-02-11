import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/makeQuizData.dart';
import 'package:international_quize_app/scene/studyScene.dart';

class SelectScene extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: ListView.builder(
        itemCount: 3,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text('${(index + 1) * 10}問'),
            onTap: () {
              makeQuizData(ref, (index + 1) * 10);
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
