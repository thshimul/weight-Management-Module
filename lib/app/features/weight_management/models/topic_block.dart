enum TopicBlockType {
  paragraph,
  section,
  bulletList,
  funFact,
  takeBacks,
  tips,
}

class TopicBlock {
  final TopicBlockType type;
  final String? title;
  final String? text;
  final List<String>? items;

  TopicBlock({
    required this.type,
    this.title,
    this.text,
    this.items,
  });
}
