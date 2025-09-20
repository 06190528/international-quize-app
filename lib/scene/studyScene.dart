import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:international_quize_app/common/ad_helper.dart';
import 'package:international_quize_app/common/const.dart';
import 'package:international_quize_app/widget/adwidget/bannerAd.view.dart';
import 'package:international_quize_app/widget/studyWidget/set_study_scene_main_widget.dart';

class StudyScene extends ConsumerWidget {
  const StudyScene({
    Key? key,
  }) : super(key: key);
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    double width = MediaQuery.of(context).size.width;
    return Container(
      color: primaryColor,
      child: Column(
        children: [
          const Expanded(child: SetStudySceneMainWidget()),
          if (isRelease)
            BannerAdWidget(
              adUnitId: AdHelper.bannerAdUnitId,
              width: width,
            ),
        ],
      ),
    );
  }
}
