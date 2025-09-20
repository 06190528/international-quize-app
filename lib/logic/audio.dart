import 'package:audioplayers/audioplayers.dart';

class CustomAudioPlayer {
  final AudioPlayer _audioPlayer = AudioPlayer();

  CustomAudioPlayer() {
    // 再生が完了したら自動的にdisposeするリスナーを設定
    _audioPlayer.onPlayerComplete.listen((event) {
      dispose();
    });
  }

  Future<void> playAndDisposeOnComplete(String assetPath) async {
    try {
      await _audioPlayer.play(AssetSource(assetPath));
    } catch (e) {
      print("エラーが発生しました: $e");
    }
  }

  void dispose() {
    _audioPlayer.dispose();
  }
}
