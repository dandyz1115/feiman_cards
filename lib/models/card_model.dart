import 'package:hive/hive.dart';

part 'card_model.g.dart';

/// 飞满卡片数据模型
@HiveType(typeId: 0)
class FeiManCard {
  @HiveField(0)
  String id;

  @HiveField(1)
  String topic; // 知识点主题

  @HiveField(2)
  String explanation; // 费曼解释（简单语言）

  @HiveField(3)
  String analogy; // 类比示例

  @HiveField(4)
  List<String> keyPoints; // 关键要点

  @HiveField(5)
  String templateId; // 卡片模板 ID

  @HiveField(6)
  String backgroundColor; // 背景颜色

  @HiveField(7)
  DateTime createdAt; // 创建时间

  @HiveField(8)
  DateTime updatedAt; // 更新时间

  @HiveField(9)
  int shareCount; // 分享次数

  FeiManCard({
    required this.id,
    required this.topic,
    required this.explanation,
    required this.analogy,
    this.keyPoints = const [],
    this.templateId = 'default',
    this.backgroundColor = '#FFFFFF',
    DateTime? createdAt,
    DateTime? updatedAt,
    this.shareCount = 0,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  /// 从 JSON 创建
  factory FeiManCard.fromJson(Map<String, dynamic> json) {
    return FeiManCard(
      id: json['id'] as String,
      topic: json['topic'] as String,
      explanation: json['explanation'] as String,
      analogy: json['analogy'] as String,
      keyPoints: (json['keyPoints'] as List<dynamic>?)?.cast<String>() ?? [],
      templateId: json['templateId'] as String? ?? 'default',
      backgroundColor: json['backgroundColor'] as String? ?? '#FFFFFF',
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      shareCount: json['shareCount'] as int? ?? 0,
    );
  }

  /// 转换为 JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topic': topic,
      'explanation': explanation,
      'analogy': analogy,
      'keyPoints': keyPoints,
      'templateId': templateId,
      'backgroundColor': backgroundColor,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'shareCount': shareCount,
    };
  }

  /// 复制并更新
  FeiManCard copyWith({
    String? id,
    String? topic,
    String? explanation,
    String? analogy,
    List<String>? keyPoints,
    String? templateId,
    String? backgroundColor,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? shareCount,
  }) {
    return FeiManCard(
      id: id ?? this.id,
      topic: topic ?? this.topic,
      explanation: explanation ?? this.explanation,
      analogy: analogy ?? this.analogy,
      keyPoints: keyPoints ?? this.keyPoints,
      templateId: templateId ?? this.templateId,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shareCount: shareCount ?? this.shareCount,
    );
  }

  /// 获取预览文本（前 50 字）
  String get previewText {
    if (explanation.length <= 50) return explanation;
    return '${explanation.substring(0, 50)}...';
  }
}
