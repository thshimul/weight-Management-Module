import 'topic_block.dart';

class TopicContent {
  final String title;
  final String intro;
  final List<TopicBlock> blocks;

  TopicContent({
    required this.title,
    required this.intro,
    required this.blocks,
  });
}
